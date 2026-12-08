set_property PACKAGE_PIN G7 [get_ports  gtrefclk_pad_n_in ] 
set_property PACKAGE_PIN G8 [get_ports  gtrefclk_pad_p_in ]

set_property PACKAGE_PIN AB7 [get_ports prbs_reset_in]
set_property IOSTANDARD LVCMOS15 [get_ports prbs_reset_in]

## LOC constrain for DRP_CLK_P/N 
 
## KC724 board constrain
# set_property LOC C25 [get_ports  DRP_CLK_IN_P]
# set_property LOC B25 [get_ports  DRP_CLK_IN_N]
## KC705 board constrain
#set_property PACKAGE_PIN AD12 [get_ports  sysclk_in_p]
#set_property IOSTANDARD LVDS [get_ports sysclk_in_p]
#set_property PACKAGE_PIN AD11 [get_ports  sysclk_in_n]
#set_property IOSTANDARD LVDS [get_ports sysclk_in_n]

set_property PACKAGE_PIN Y20 [get_ports sfp_tx_disable]
set_property IOSTANDARD LVCMOS25 [get_ports sfp_tx_disable]
set_property PACKAGE_PIN P19 [get_ports sfp_los]
set_property IOSTANDARD LVCMOS25 [get_ports sfp_los]


set_property PACKAGE_PIN AB8 [get_ports qplllock_out]
set_property IOSTANDARD LVCMOS15 [get_ports qplllock_out]
################################# mgt wrapper constraints #####################

##---------- Set placement for gt0_gtx_wrapper_i/GTXE2_CHANNEL ------
set_property LOC GTXE2_CHANNEL_X0Y10 [get_cells gtx_inst/inst/gtwizard_0_init_i/gtwizard_0_i/gt0_gtwizard_0_i/gtxe2_i]

##---------- Set ASYNC_REG for flop which have async input ----------
##set_property ASYNC_REG TRUE [get_cells -hier -filter {name=~*gt0_frame_gen*system_reset_r_reg}]
##set_property ASYNC_REG TRUE [get_cells -hier -filter {name=~*gt0_frame_check*system_reset_r_reg}]

set_property PACKAGE_PIN G4 [get_ports rxn]
set_property PACKAGE_PIN G3 [get_ports rxp]

set_property PACKAGE_PIN H1 [get_ports txn]
set_property PACKAGE_PIN H2 [get_ports txp]

##---------- Set False Path from one clock to other ----------

connect_debug_port dbg_hub/clk [get_pins -filter {REF_PIN_NAME=~*O} -of_objects [get_cells -hierarchical -filter {NAME =~ *DRP_CLK_BUFG*}]]
