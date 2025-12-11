// -----------------------------------------------------------------------------
// Stable multi-module CAN + MAX31855 firmware (MCP2515 shared SPI)
// Startup spike fix: 2-conversion preload + early glitch reject
// -----------------------------------------------------------------------------
#include <avr/io.h>
#include <avr/sfr_defs.h>
#include <util/delay.h>
#include <mcp_can.h>
#include <SPI.h>
#include <avr/interrupt.h>
#include <avr/eeprom.h>
#include <Adafruit_MAX31855.h>
#include <math.h>

#define VERSION 1.0

//Fuses
//EXTENDED	0x05
//HIGH		0xDE
//LOW		0xFF

/* ───────── compile-time settings ───────── */
const uint8_t  NUM_TC     = 8;
const float    EMA_ALPHA  = 0.03f;     // smoothing factor
const uint16_t T1_TICKS   = 7500;      // 120 ms @ 16 MHz, prescaler 256
const uint16_t CONV_MS    = 120;       // conservative conv. time (MAX31855 ~100–110 ms)
const float    STARTUP_GLITCH_F = 60.0f; // reject >60°F jumps during warmup
const uint32_t STARTUP_GLITCH_MS = 5000; // only apply for first 5 seconds

/* ───────── objects ───────── */
Adafruit_MAX31855 tc_amp = Adafruit_MAX31855(4);  // CS pin PD4
MCP_CAN           CAN0(10);                       // CS pin PB2

/* ───────── RAM buffers ───────── */
float current_temp[NUM_TC] = {NAN};
float last_good[NUM_TC]    = {NAN};
float tcValue[NUM_TC]      = {0};

/* ───────── CAN bookkeeping ───────── */
long unsigned int rxId;
unsigned char len = 0;
unsigned char rxBuf[8];

uint16_t CAN_W_version_arbID;
uint16_t CAN_R_param_req_arbID;
uint16_t CAN_R_address_arbID;
uint16_t CAN_W_live_0_arbID;
uint16_t CAN_W_live_1_arbID;
uint16_t CAN_W_live_2_arbID;
uint16_t CAN_W_live_3_arbID;

/* ───────── EEPROM: node address ───────── */
uint8_t  EEMEM mem_module_address;
uint8_t  module_address;

/* ───────── flags ───────── */
volatile bool tc_tick = false;
volatile bool can_irq_pending = false;

/* ───────── helpers ───────── */
static void initCANaddresses(uint8_t base) {
	CAN_R_param_req_arbID = 0x010 | base;
	CAN_R_address_arbID   = 0x020 | base;
	CAN_W_live_0_arbID    = 0x100 | base;
	CAN_W_live_1_arbID    = 0x110 | base;
	CAN_W_live_2_arbID    = 0x120 | base;
	CAN_W_live_3_arbID    = 0x130 | base;
	CAN_W_version_arbID   = 0x200 | base;
}

static inline bool CAN_trySendFloats(uint16_t id, float a, float b) {
	uint32_t ua = *(uint32_t *)&a;
	uint32_t ub = *(uint32_t *)&b;
	byte msg[8] = {
		(byte)ua, (byte)(ua>>8), (byte)(ua>>16), (byte)(ua>>24),
		(byte)ub, (byte)(ub>>8), (byte)(ub>>16), (byte)(ub>>24)
	};
	return CAN0.sendMsgBuf(id, 0, 8, msg) == CAN_OK;
}

/* ───────── ISRs ───────── */
ISR(INT0_vect) {
	if (bit_is_clear(PIND, PD2)) can_irq_pending = true;  // MCP2515 INT low
}
ISR(TIMER1_COMPA_vect) { tc_tick = true; }

/* ───────── init functions ───────── */
static void initTimer1() {
	cli();
	TCCR1A = 0;
	TCCR1B = 0;
	TCNT1  = 0;
	OCR1A  = T1_TICKS - 1;
	TCCR1B |= (1 << WGM12);
	TCCR1B |= (1 << CS12);
	TIMSK1 |= (1 << OCIE1A);
	sei();
}
static void initInterrupt0() {
	EIMSK |= (1 << INT0);
	EICRA &= ~(1 << ISC00);
	EICRA |=  (1 << ISC01);   // falling edge only
	sei();
}

/* ───────── MUX control ───────── */
static inline void toggleMUXdigitals(uint8_t ch) {
	PORTC = (PORTC & ~0b111) | (ch & 0b111);
}

/* ───────── calibration poly ───────── */
static inline float evalPoly2(float x, float a, float b, float c) {
	return (a * x + b) * x + c;
}

/* ───────── EMA ───────── */
static inline void pushSample(uint8_t i, float sample) {
	if (isnan(current_temp[i])) {
		current_temp[i] = sample;   // seed EMA on first good sample
		} else {
		current_temp[i] += EMA_ALPHA * (sample - current_temp[i]);
	}
}

/* ───────── startup glitch filter ───────── */
static inline bool plausible(uint8_t i, float raw, uint32_t now_ms) {
	if (isnan(raw)) return false;
	if (isnan(current_temp[i])) return true; // allow seeding
	if (now_ms > STARTUP_GLITCH_MS) return true;
	return fabsf(raw - current_temp[i]) <= STARTUP_GLITCH_F;
}

/* ───────── thermocouple service ───────── */
void serviceThermocouples() {
	static uint8_t ch = 0;
	uint32_t now = millis();

	cli();                                // avoid SPI overlap with MCP2515
	float raw = tc_amp.readFahrenheit();  // this read corresponds to the channel
	sei();

	if (plausible(ch, raw, now)) {
		last_good[ch] = raw;
		pushSample(ch, raw);
		} else if (!isnan(last_good[ch])) {
		// ignore implausible spike during startup; keep last good
		pushSample(ch, last_good[ch]);
	} // else: still NaN, leave as-is; will seed later

	tcValue[ch] = evalPoly2(current_temp[ch], -0.000878391f, 1.42561f, -29.2032f);

	// advance to next channel and let it convert for next tick
	ch = (ch + 1) % NUM_TC;
	toggleMUXdigitals(ch);
	delayMicroseconds(10);
}

/* ───────── CAN service ───────── */
void serviceCAN() {
	while (bit_is_clear(PIND, PD2)) {     // drain until INT goes high
		CAN0.readMsgBuf(&rxId, &len, rxBuf);
		if (rxId == CAN_R_param_req_arbID) {
			cli(); CAN_trySendFloats(CAN_W_version_arbID, VERSION, 0); sei();
			} else if (rxId == CAN_R_address_arbID) {
			module_address = rxBuf[0];
			initCANaddresses(module_address);
			eeprom_update_byte(&mem_module_address, module_address);
		}
	}
	can_irq_pending = false;
}

/* ───────── CAN health check ───────── */
void canHealthCheck() {
	static uint32_t lastKick = 0;
	if (millis() - lastKick > 1000) {
		lastKick = millis();
		CAN0.setMode(MCP_NORMAL); // reassert Normal mode (bus-off recovery)
	}
}

/* ───────── setup ───────── */
void setup() {
	randomSeed(analogRead(0));
	delay(random(0,50));      // de-sync modules a bit

	initInterrupt0();

	module_address = eeprom_read_byte(&mem_module_address);
	//if (module_address == 0xFF || module_address == 0x00) module_address = 1;
	initCANaddresses(module_address);

	CAN0.begin(MCP_STDEXT, CAN_500KBPS, MCP_16MHZ);
	CAN0.setMode(MCP_NORMAL);

	DDRC |= (1 << DDC0) | (1 << DDC1) | (1 << DDC2);

	tc_amp.begin();
	delay(10);

	// ---------- Per-channel PRELOAD with 2-conversion settle ----------
	for (uint8_t ch = 0; ch < NUM_TC; ch++) {
		toggleMUXdigitals(ch);
		delayMicroseconds(10);
		// 1) wait one full conversion, do a dummy read (discard)
		delay(CONV_MS);
		cli(); (void)tc_amp.readFahrenheit(); sei();
		// 2) wait a second full conversion, then take the seed value
		delay(CONV_MS);
		cli(); float raw = tc_amp.readFahrenheit(); sei();
		if (!isnan(raw)) {
			current_temp[ch] = raw;
			last_good[ch]    = raw;
			tcValue[ch]      = evalPoly2(raw, -0.000878391f, 1.42561f, -29.2032f);
			} else {
			current_temp[ch] = NAN;  // will seed later
			last_good[ch]    = NAN;
		}
	}
	// start scanning from channel 0
	toggleMUXdigitals(0);
	delayMicroseconds(10);

	initTimer1();
}

/* ───────── main loop ───────── */
void loop() {
	static uint32_t can_timer = 0;

	if (can_irq_pending) serviceCAN();

	if (tc_tick) {
		tc_tick = false;
		serviceThermocouples();
	}

	if (millis() - can_timer > 100) {
		can_timer = millis();
		cli();
		CAN_trySendFloats(CAN_W_live_0_arbID, tcValue[0], tcValue[1]);
		CAN_trySendFloats(CAN_W_live_1_arbID, tcValue[2], tcValue[3]);
		CAN_trySendFloats(CAN_W_live_2_arbID, tcValue[4], tcValue[5]);
		CAN_trySendFloats(CAN_W_live_3_arbID, tcValue[6], tcValue[7]);
		sei();
	}

	canHealthCheck();
}
