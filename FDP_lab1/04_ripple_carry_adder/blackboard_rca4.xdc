# Real Digital Blackboard Rev. D (xc7z007sclg400-1)
# Top: ripple_carry_adder_4bit. Source: Vivado 2022.2 blackboard/part0_pins.xml

set_property -dict { PACKAGE_PIN R17 IOSTANDARD LVCMOS33 } [get_ports {a[0]}] ; # SW0
set_property -dict { PACKAGE_PIN U20 IOSTANDARD LVCMOS33 } [get_ports {a[1]}] ; # SW1
set_property -dict { PACKAGE_PIN R16 IOSTANDARD LVCMOS33 } [get_ports {a[2]}] ; # SW2
set_property -dict { PACKAGE_PIN N16 IOSTANDARD LVCMOS33 } [get_ports {a[3]}] ; # SW3

set_property -dict { PACKAGE_PIN R14 IOSTANDARD LVCMOS33 } [get_ports {b[0]}] ; # SW4
set_property -dict { PACKAGE_PIN P14 IOSTANDARD LVCMOS33 } [get_ports {b[1]}] ; # SW5
set_property -dict { PACKAGE_PIN L15 IOSTANDARD LVCMOS33 } [get_ports {b[2]}] ; # SW6
set_property -dict { PACKAGE_PIN M15 IOSTANDARD LVCMOS33 } [get_ports {b[3]}] ; # SW7

set_property -dict { PACKAGE_PIN T10 IOSTANDARD LVCMOS33 } [get_ports {cin}] ; # SW8

set_property -dict { PACKAGE_PIN N20 IOSTANDARD LVCMOS33 } [get_ports {sum[0]}] ; # LED0
set_property -dict { PACKAGE_PIN P20 IOSTANDARD LVCMOS33 } [get_ports {sum[1]}] ; # LED1
set_property -dict { PACKAGE_PIN R19 IOSTANDARD LVCMOS33 } [get_ports {sum[2]}] ; # LED2
set_property -dict { PACKAGE_PIN T20 IOSTANDARD LVCMOS33 } [get_ports {sum[3]}] ; # LED3

set_property -dict { PACKAGE_PIN T19 IOSTANDARD LVCMOS33 } [get_ports {cout}] ; # LED4
