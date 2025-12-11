EESchema Schematic File Version 4
EELAYER 30 0
EELAYER END
$Descr USLetter 11000 8500
encoding utf-8
Sheet 3 4
Title ""
Date ""
Rev ""
Comp ""
Comment1 ""
Comment2 ""
Comment3 ""
Comment4 ""
$EndDescr
$Comp
L power:GND #PWR?
U 1 1 5E2D10B9
P 4200 4800
AR Path="/5E2D10B9" Ref="#PWR?"  Part="1" 
AR Path="/5E2CDBE5/5E2D10B9" Ref="#PWR020"  Part="1" 
F 0 "#PWR020" H 4200 4550 50  0001 C CNN
F 1 "GND" H 4200 4650 50  0000 C CNN
F 2 "" H 4200 4800 50  0000 C CNN
F 3 "" H 4200 4800 50  0000 C CNN
	1    4200 4800
	1    0    0    -1  
$EndComp
$Comp
L Device:C C?
U 1 1 5E2D10BF
P 4200 3250
AR Path="/5E2D10BF" Ref="C?"  Part="1" 
AR Path="/5E2CDBE5/5E2D10BF" Ref="C18"  Part="1" 
F 0 "C18" H 4225 3350 50  0000 L CNN
F 1 "0.1uF" H 4225 3150 50  0000 L CNN
F 2 "Capacitor_SMD:C_0805_2012Metric" H 4238 3100 50  0001 C CNN
F 3 "" H 4200 3250 50  0000 C CNN
	1    4200 3250
	1    0    0    -1  
$EndComp
$Comp
L Device:R R?
U 1 1 5E2D10C5
P 6850 3850
AR Path="/5E2D10C5" Ref="R?"  Part="1" 
AR Path="/5E2CDBE5/5E2D10C5" Ref="R5"  Part="1" 
F 0 "R5" V 6750 3850 50  0000 C CNN
F 1 "10K" V 6850 3850 50  0000 C CNN
F 2 "Resistor_SMD:R_0805_2012Metric" V 6780 3850 50  0001 C CNN
F 3 "" H 6850 3850 50  0000 C CNN
	1    6850 3850
	0    1    1    0   
$EndComp
Text GLabel 6200 4100 2    60   Input ~ 0
TXD
Text GLabel 6200 4000 2    60   Input ~ 0
RXD
Wire Wire Line
	4200 4600 4300 4600
Wire Wire Line
	4200 4700 4300 4700
Connection ~ 4200 4700
Wire Wire Line
	6950 3400 7100 3400
Wire Wire Line
	7100 3350 7100 3400
Connection ~ 7100 3400
Wire Wire Line
	7100 3050 7100 3000
Connection ~ 7100 3000
Wire Wire Line
	4200 2700 4300 2700
Connection ~ 4200 4600
Connection ~ 4200 2700
Wire Wire Line
	6200 3850 6650 3850
Wire Wire Line
	7000 3850 7100 3850
Wire Wire Line
	7400 3400 7400 3350
Wire Wire Line
	7400 3000 7400 3050
Wire Wire Line
	6650 3850 6650 4000
Connection ~ 6650 3850
Text GLabel 6200 2600 2    60   Input ~ 0
SS
Text GLabel 6200 2700 2    60   Input ~ 0
MOSI
Text GLabel 6200 2800 2    60   Input ~ 0
MISO
Text GLabel 6200 2900 2    60   Input ~ 0
SCK
Text GLabel 6750 4000 2    60   Input ~ 0
RST
Wire Wire Line
	6650 4000 6750 4000
Text GLabel 7100 3850 2    60   Input ~ 0
5V
$Comp
L Device:Crystal X?
U 1 1 5E2D10ED
P 7400 3200
AR Path="/5E2D10ED" Ref="X?"  Part="1" 
AR Path="/5E2CDBE5/5E2D10ED" Ref="X1"  Part="1" 
F 0 "X1" H 7400 3350 50  0000 C CNN
F 1 "Crystal" H 7400 3050 50  0001 C CNN
F 2 "Crystal:Crystal_SMD_HC49-SD" H 7400 3200 50  0001 C CNN
F 3 "" H 7400 3200 50  0001 C CNN
	1    7400 3200
	0    -1   -1   0   
$EndComp
$Comp
L Device:C C?
U 1 1 5E2D10F3
P 7650 3000
AR Path="/5E2D10F3" Ref="C?"  Part="1" 
AR Path="/5E2CDBE5/5E2D10F3" Ref="C19"  Part="1" 
F 0 "C19" V 7700 3050 50  0000 L CNN
F 1 "22pF" V 7500 2900 50  0000 L CNN
F 2 "Capacitor_SMD:C_0805_2012Metric" H 7688 2850 50  0001 C CNN
F 3 "" H 7650 3000 50  0001 C CNN
	1    7650 3000
	0    1    1    0   
$EndComp
$Comp
L Device:C C?
U 1 1 5E2D10F9
P 7650 3400
AR Path="/5E2D10F9" Ref="C?"  Part="1" 
AR Path="/5E2CDBE5/5E2D10F9" Ref="C20"  Part="1" 
F 0 "C20" V 7700 3450 50  0000 L CNN
F 1 "22pF" V 7500 3300 50  0000 L CNN
F 2 "Capacitor_SMD:C_0805_2012Metric" H 7688 3250 50  0001 C CNN
F 3 "" H 7650 3400 50  0001 C CNN
	1    7650 3400
	0    1    1    0   
$EndComp
Connection ~ 7400 3000
Connection ~ 7400 3400
$Comp
L power:GND #PWR?
U 1 1 5E2D1101
P 7900 3550
AR Path="/5E2D1101" Ref="#PWR?"  Part="1" 
AR Path="/5E2CDBE5/5E2D1101" Ref="#PWR021"  Part="1" 
F 0 "#PWR021" H 7900 3300 50  0001 C CNN
F 1 "GND" H 7900 3400 50  0000 C CNN
F 2 "" H 7900 3550 50  0000 C CNN
F 3 "" H 7900 3550 50  0000 C CNN
	1    7900 3550
	1    0    0    -1  
$EndComp
Wire Wire Line
	7800 3000 7900 3000
Wire Wire Line
	7900 3000 7900 3400
Wire Wire Line
	7800 3400 7900 3400
Connection ~ 7900 3400
$Comp
L Device:C C?
U 1 1 5E2D110B
P 3800 3250
AR Path="/5E2D110B" Ref="C?"  Part="1" 
AR Path="/5E2CDBE5/5E2D110B" Ref="C17"  Part="1" 
F 0 "C17" H 3825 3350 50  0000 L CNN
F 1 "0.1uF" H 3825 3150 50  0000 L CNN
F 2 "Capacitor_SMD:C_0805_2012Metric" H 3838 3100 50  0001 C CNN
F 3 "" H 3800 3250 50  0000 C CNN
	1    3800 3250
	1    0    0    -1  
$EndComp
Wire Wire Line
	4300 3000 3800 3000
Wire Wire Line
	3800 3000 3800 3100
$Comp
L power:GND #PWR?
U 1 1 5E2D1113
P 3800 3450
AR Path="/5E2D1113" Ref="#PWR?"  Part="1" 
AR Path="/5E2CDBE5/5E2D1113" Ref="#PWR018"  Part="1" 
F 0 "#PWR018" H 3800 3200 50  0001 C CNN
F 1 "GND" H 3800 3300 50  0000 C CNN
F 2 "" H 3800 3450 50  0000 C CNN
F 3 "" H 3800 3450 50  0000 C CNN
	1    3800 3450
	1    0    0    -1  
$EndComp
Wire Wire Line
	3800 3400 3800 3450
Wire Wire Line
	4200 4700 4200 4800
Wire Wire Line
	7100 3400 7400 3400
Wire Wire Line
	7100 3000 7400 3000
Wire Wire Line
	4200 2400 4300 2400
Wire Wire Line
	4200 4600 4200 4700
Wire Wire Line
	4200 2700 4200 3100
Wire Wire Line
	6650 3850 6700 3850
Wire Wire Line
	7400 3000 7500 3000
Wire Wire Line
	7400 3400 7500 3400
Wire Wire Line
	7900 3400 7900 3550
$Comp
L Device:R R?
U 1 1 5E2D113D
P 7100 3200
AR Path="/5E2D113D" Ref="R?"  Part="1" 
AR Path="/5E2CDBE5/5E2D113D" Ref="R6"  Part="1" 
F 0 "R6" V 7180 3200 50  0000 C CNN
F 1 "1M" V 7100 3200 50  0000 C CNN
F 2 "Resistor_SMD:R_0805_2012Metric" V 7030 3200 50  0001 C CNN
F 3 "" H 7100 3200 50  0000 C CNN
	1    7100 3200
	-1   0    0    1   
$EndComp
Text GLabel 6200 3550 2    60   Input ~ 0
MIO_0
Text GLabel 6200 3650 2    60   Input ~ 0
MIO_1
Text GLabel 6200 4300 2    60   Input ~ 0
DIO_0
Text GLabel 6200 4400 2    60   Input ~ 0
CS
Text GLabel 6200 4200 2    60   Input ~ 0
INT
Text GLabel 6200 4700 2    60   Input ~ 0
CAN_ADDR
Text GLabel 6200 3350 2    60   Input ~ 0
PWM_EN
Text GLabel 6200 3450 2    60   Input ~ 0
MTR_AMPS
Text GLabel 6200 4600 2    60   Input ~ 0
PWM_AVR
Text GLabel 6200 2400 2    60   Input ~ 0
RLY_0
Text GLabel 6200 2500 2    60   Input ~ 0
RLY_1
Text GLabel 6200 4500 2    60   Input ~ 0
EXT_ENABLE
Text GLabel 6200 3250 2    60   Input ~ 0
12V_DI_0_AVR
Wire Wire Line
	6950 3100 6950 3400
Wire Wire Line
	6200 3100 6950 3100
Wire Wire Line
	6200 3000 7100 3000
Text GLabel 4100 2400 0    60   Input ~ 0
5V
Wire Wire Line
	4100 2400 4200 2400
Connection ~ 4200 2400
$Comp
L stack-temp-pcb-rescue:ATMEGA328P-PU_(28-DIP)-_GARRETTS_PARTS U5
U 1 1 611FD2A6
P 5200 3500
AR Path="/611FD2A6" Ref="U5"  Part="1" 
AR Path="/5E2CDBE5/611FD2A6" Ref="U5"  Part="1" 
F 0 "U5" H 4500 4750 50  0000 C CNN
F 1 "ATMEGA328P-PU_(28-DIP)" H 5550 2150 50  0000 C CNN
F 2 "Package_DIP:DIP-28_W7.62mm" H 5250 2000 50  0001 C CIN
F 3 "https://www.digikey.com/en/products/detail/microchip-technology/ATMEGA328P-PU/1914589" H 5200 3500 50  0001 C CNN
	1    5200 3500
	1    0    0    -1  
$EndComp
Wire Wire Line
	4200 3400 4200 4600
Wire Wire Line
	4200 2400 4200 2700
Text GLabel 6200 3750 2    60   Input ~ 0
MIO_2
$EndSCHEMATC
