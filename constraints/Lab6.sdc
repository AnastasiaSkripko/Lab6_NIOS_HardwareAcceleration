## Generated SDC file "Lab3.sdc"

## Copyright (C) 2018  Intel Corporation. All rights reserved.
## Your use of Intel Corporation's design tools, logic functions 
## and other software and tools, and its AMPP partner logic 
## functions, and any output files from any of the foregoing 
## (including device programming or simulation files), and any 
## associated documentation or information are expressly subject 
## to the terms and conditions of the Intel Program License 
## Subscription Agreement, the Intel Quartus Prime License Agreement,
## the Intel FPGA IP License Agreement, or other applicable license
## agreement, including, without limitation, that your use is for
## the sole purpose of programming logic devices manufactured by
## Intel and sold by Intel or its authorized distributors.  Please
## refer to the applicable agreement for further details.


## VENDOR  "Altera"
## PROGRAM "Quartus Prime"
## VERSION "Version 18.1.0 Build 625 09/12/2018 SJ Lite Edition"

## DATE    "Tue Mar 31 16:37:05 2026"

##
## DEVICE  "10M50DAF484C7G"
##


#**************************************************************
# Time Information
#**************************************************************

set_time_format -unit ns -decimal_places 3



#**************************************************************
# Create Clock
#**************************************************************

create_clock -name {altera_reserved_tck} -period 100.000 -waveform { 0.000 50.000 } [get_ports {altera_reserved_tck}]
create_clock -name {clk} -period 40.000 -waveform { 0.000 20.000 } [get_ports {clk}]

#**************************************************************
# Create Generated Clock
#**************************************************************



#**************************************************************
# Set Clock Latency
#**************************************************************



#**************************************************************
# Set Clock Uncertainty
#**************************************************************



#**************************************************************
# Set Input Delay
#**************************************************************

set_input_delay -add_delay  -clock [get_clocks {altera_reserved_tck}]  10.000 [get_ports {altera_reserved_tdi}]
set_input_delay -add_delay  -clock [get_clocks {altera_reserved_tck}]  10.000 [get_ports {altera_reserved_tms}]
set_input_delay -add_delay  -clock [get_clocks {clk}]  10.000 [get_ports {pbb}]
set_input_delay -add_delay  -clock [get_clocks {clk}]  10.000 [get_ports {dataa[0]}]
set_input_delay -add_delay  -clock [get_clocks {clk}]  10.000 [get_ports {dataa[1]}]
set_input_delay -add_delay  -clock [get_clocks {clk}]  10.000 [get_ports {dataa[2]}]
set_input_delay -add_delay  -clock [get_clocks {clk}]  10.000 [get_ports {dataa[3]}]
set_input_delay -add_delay  -clock [get_clocks {clk}]  10.000 [get_ports {dataa[4]}]
set_input_delay -add_delay  -clock [get_clocks {clk}]  10.000 [get_ports {datab[0]}]
set_input_delay -add_delay  -clock [get_clocks {clk}]  10.000 [get_ports {datab[1]}]
set_input_delay -add_delay  -clock [get_clocks {clk}]  10.000 [get_ports {datab[2]}]
set_input_delay -add_delay  -clock [get_clocks {clk}]  10.000 [get_ports {datab[3]}]
set_input_delay -add_delay  -clock [get_clocks {clk}]  10.000 [get_ports {datab[4]}]


#**************************************************************
# Set Output Delay
#**************************************************************

set_output_delay -add_delay  -clock [get_clocks {altera_reserved_tck}]  10.000 [get_ports {altera_reserved_tdo}]
set_output_delay -add_delay  -clock [get_clocks {clk}]  10.000 [get_ports {led[0]}]
set_output_delay -add_delay  -clock [get_clocks {clk}]  10.000 [get_ports {led[1]}]
set_output_delay -add_delay  -clock [get_clocks {clk}]  10.000 [get_ports {led[2]}]
set_output_delay -add_delay  -clock [get_clocks {clk}]  10.000 [get_ports {led[3]}]
set_output_delay -add_delay  -clock [get_clocks {clk}]  10.000 [get_ports {led[4]}]
set_output_delay -add_delay  -clock [get_clocks {clk}]  10.000 [get_ports {led[5]}]
set_output_delay -add_delay  -clock [get_clocks {clk}]  10.000 [get_ports {led[6]}]
set_output_delay -add_delay  -clock [get_clocks {clk}]  10.000 [get_ports {led[7]}]
set_output_delay -add_delay  -clock [get_clocks {clk}]  10.000 [get_ports {led[8]}]
set_output_delay -add_delay  -clock [get_clocks {clk}]  10.000 [get_ports {led[9]}]


#**************************************************************
# Set Clock Groups
#**************************************************************

set_clock_groups -asynchronous -group [get_clocks {altera_reserved_tck}] 


#**************************************************************
# Set False Path
#**************************************************************


#**************************************************************
# Set Multicycle Path
#**************************************************************



#**************************************************************
# Set Maximum Delay
#**************************************************************



#**************************************************************
# Set Minimum Delay
#**************************************************************



#**************************************************************
# Set Input Transition
#**************************************************************

