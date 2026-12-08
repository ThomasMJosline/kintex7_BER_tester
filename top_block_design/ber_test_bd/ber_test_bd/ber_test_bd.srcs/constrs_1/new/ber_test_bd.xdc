set_property PACKAGE_PIN AD12 [get_ports clk_in_p]
set_property PACKAGE_PIN AD11 [get_ports clk_in_n]
set_property IOSTANDARD LVDS [get_ports clk_in_p]
set_property IOSTANDARD LVDS [get_ports clk_in_n]


set_property PACKAGE_PIN Y20 [get_ports sfp_tx_disable]
set_property IOSTANDARD LVCMOS25 [get_ports sfp_tx_disable]

set_property PACKAGE_PIN AB7 [get_ports reset]
set_property IOSTANDARD LVCMOS15 [get_ports reset]

set_property PACKAGE_PIN G7 [get_ports gtrefclk_pad_n_in]
set_property PACKAGE_PIN G8 [get_ports gtrefclk_pad_p_in]


set_property PACKAGE_PIN G4 [get_ports rxp]   
set_property PACKAGE_PIN G3 [get_ports rxn]   
set_property PACKAGE_PIN H2 [get_ports txp]   
set_property PACKAGE_PIN H1 [get_ports txn]

set_property PACKAGE_PIN M19 [get_ports rs232_uart_rxd]
set_property IOSTANDARD LVCMOS25 [get_ports {rs232_uart_rxd}]
set_property PACKAGE_PIN K24 [get_ports rs232_uart_txd]
set_property IOSTANDARD LVCMOS25 [get_ports {rs232_uart_txd}]


set_property PACKAGE_PIN P19 [get_ports sfp_los]
set_property IOSTANDARD LVCMOS25 [get_ports sfp_los]


##---------- Set placement for gt0_gtx_wrapper_i/GTXE2_CHANNEL ------
set_property LOC GTXE2_CHANNEL_X0Y10 [get_cells gtx_inst/inst/gtwizard_0_init_i/gtwizard_0_i/gt0_gtwizard_0_i/gtxe2_i]