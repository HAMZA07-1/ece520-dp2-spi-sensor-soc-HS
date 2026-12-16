## ============================================================================
## ECE 520/L - Design Project Part 2 - SPI Sensor SoC Integration
## Zybo Z7-10 : PMOD ALS on PMOD header JA
## Pins checked against Digilent Zybo-Z7-Master.xdc (ja[0..3] = N15, L14, K16, K14)
##
## IMPORTANT: the block-design external ports must be named exactly
## cs_n, mosi, miso, sclk (remove the "_0" Vivado adds when you Make External).
## ============================================================================

# PMOD JA - Used by PMOD ALS
set_property PACKAGE_PIN N15 [get_ports {cs_n}] ;# JA pin 1 (CS)
set_property PACKAGE_PIN L14 [get_ports {mosi}] ;# JA pin 2 (NC on PMOD ALS)
set_property PACKAGE_PIN K16 [get_ports {miso}] ;# JA pin 3 (SDO)
set_property PACKAGE_PIN K14 [get_ports {sclk}] ;# JA pin 4 (SCK)
set_property IOSTANDARD LVCMOS33 [get_ports {cs_n mosi miso sclk}]
