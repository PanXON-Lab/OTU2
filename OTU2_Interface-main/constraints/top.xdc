set_property PACKAGE_PIN D2 [get_ports {gt_rxp_in_eth[0]}]
set_property PACKAGE_PIN D1 [get_ports {gt_rxn_in_eth[0]}]
set_property PACKAGE_PIN F7 [get_ports {gt_txp_out_eth[0]}]
set_property PACKAGE_PIN F6 [get_ports {gt_txn_out_eth[0]}]

set_property PACKAGE_PIN C4 [get_ports {gt_rxp_in_eth[1]}]
set_property PACKAGE_PIN C3 [get_ports {gt_rxn_in_eth[1]}]
set_property PACKAGE_PIN E5 [get_ports {gt_txp_out_eth[1]}]
set_property PACKAGE_PIN E4 [get_ports {gt_txn_out_eth[1]}]



set_property PACKAGE_PIN H6 [get_ports REFCLK_GT_N_ETH]
set_property PACKAGE_PIN H7 [get_ports REFCLK_GT_P_ETH]
set_property PACKAGE_PIN M6 [get_ports REFCLK_GT_N_OTU]
set_property PACKAGE_PIN M7 [get_ports REFCLK_GT_P_OTU]

#set_property package_pin F1 [get_ports gt_rxn_in_eth[0]]
#set_property package_pin F2 [get_ports gt_rxp_in_eth[0]]
#set_property package_pin G4 [get_ports gt_txn_out_eth[0]]
#set_property package_pin G5 [get_ports gt_txp_out_eth[0]]
#set_property PACKAGE_PIN M6 [get_ports REFCLK_GT_N_ETH]
#set_property PACKAGE_PIN M7 [get_ports REFCLK_GT_P_ETH]
#set_property PACKAGE_PIN H6 [get_ports mgtrefclk1_x0y2_n]
#set_property PACKAGE_PIN H7 [get_ports mgtrefclk1_x0y2_p]

set_property IOSTANDARD LVDS [get_ports sys_clk_p]
set_property PACKAGE_PIN J23 [get_ports sys_clk_p]
set_property PACKAGE_PIN J24 [get_ports sys_clk_n]
set_property IOSTANDARD LVDS [get_ports sys_clk_n]

set_property PACKAGE_PIN K22 [get_ports sys_clk_100]
set_property IOSTANDARD LVCMOS12 [get_ports sys_clk_100]

set_property PACKAGE_PIN AF13 [get_ports sys_rst]
set_property IOSTANDARD LVCMOS33 [get_ports sys_rst]

set_property PACKAGE_PIN W13 [get_ports {SFP_TX_disable[0]}]
set_property PACKAGE_PIN Y13 [get_ports {SFP_TX_disable[1]}]
set_property PACKAGE_PIN U25 [get_ports {SFP_TX_disable[2]}]
set_property PACKAGE_PIN T25 [get_ports {SFP_TX_disable[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {SFP_TX_disable[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {SFP_TX_disable[1]}]
set_property IOSTANDARD LVCMOS18 [get_ports {SFP_TX_disable[2]}]
set_property IOSTANDARD LVCMOS18 [get_ports {SFP_TX_disable[3]}]

set_property PACKAGE_PIN AA13 [get_ports {SFP_RS_1[0]}]
set_property PACKAGE_PIN W12 [get_ports {SFP_RS_1[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {SFP_RS_1[*]}]

set_property PACKAGE_PIN W14 [get_ports {SFP_RS_2[0]}]
set_property PACKAGE_PIN W15 [get_ports {SFP_RS_2[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {SFP_RS_2[*]}]

set_property PACKAGE_PIN AC14 [get_ports QSFP_ResetL]
set_property PACKAGE_PIN AD13 [get_ports QSFP_LPMode]
set_property IOSTANDARD LVCMOS33 [get_ports QSFP_ResetL]
set_property IOSTANDARD LVCMOS33 [get_ports QSFP_LPMode]

set_property PACKAGE_PIN AA14 [get_ports sys_clk_led]
set_property IOSTANDARD LVCMOS33 [get_ports sys_clk_led]
set_property PACKAGE_PIN AE13 [get_ports pll_clk_led]
set_property IOSTANDARD LVCMOS33 [get_ports pll_clk_led]

#create_clock -period 6.400 -name clk_REFCLK_GT_P_ETH_n [get_ports REFCLK_GT_P_ETH]
#create_clock -period 10.000 -name clk_sys_clk_p [get_ports sys_clk_p]
create_clock -period 10.000 -name sys_clk_100_new [get_ports sys_clk_100]

create_clock -period 6.400 -name REFCLK_GT_P_OTU -waveform {0.000 3.200} [get_ports REFCLK_GT_P_OTU]



set_false_path -from [get_clocks clk_250_clk_wiz_0] -to [get_clocks {rxoutclk_out[0]}]
set_false_path -from [get_clocks clk_250_clk_wiz_0] -to [get_clocks {rxoutclk_out[0]_1}]
set_false_path -from [get_clocks clk_250_clk_wiz_0] -to [get_clocks {txoutclk_out[0]}]
set_false_path -from [get_clocks clk_250_clk_wiz_0] -to [get_clocks {txoutclk_out[0]_1}]

set_clock_groups -asynchronous -group [get_clocks {txoutclk_out[0]}] -group [get_clocks clk_250_clk_wiz_0]
set_clock_groups -asynchronous -group [get_clocks {txoutclk_out[0]_1}] -group [get_clocks clk_250_clk_wiz_0]
set_clock_groups -asynchronous -group [get_clocks {gtwiz_userclk_rx_srcclk_out[0]}] -group [get_clocks clk_250_clk_wiz_0]
set_clock_groups -asynchronous -group [get_clocks {gtwiz_userclk_rx_srcclk_out[0]_1}] -group [get_clocks clk_250_clk_wiz_0]
set_clock_groups -asynchronous -group [get_clocks {rxoutclk_out[0]}] -group [get_clocks clk_250_clk_wiz_0]
set_clock_groups -asynchronous -group [get_clocks {rxoutclk_out[0]_1}] -group [get_clocks clk_250_clk_wiz_0]
set_clock_groups -asynchronous -group [get_clocks clk_250_clk_wiz_0] -group [get_clocks {gtwiz_userclk_rx_srcclk_out[0]}]
set_clock_groups -asynchronous -group [get_clocks clk_250_clk_wiz_0] -group [get_clocks {gtwiz_userclk_rx_srcclk_out[0]_1}]
set_clock_groups -asynchronous -group [get_clocks clk_250_clk_wiz_0] -group [get_clocks {gtwiz_userclk_tx_srcclk_out[0]}]
set_clock_groups -asynchronous -group [get_clocks clk_250_clk_wiz_0] -group [get_clocks {gtwiz_userclk_tx_srcclk_out[0]_1}]

set_false_path -from [get_clocks -of_objects [get_pins inst_clk/inst/mmcme4_adv_inst/CLKOUT0]] -to [get_clocks -of_objects [get_pins inst_clk/inst/mmcme4_adv_inst/CLKOUT2]]

create_debug_core u_ila_0 ila
set_property ALL_PROBE_SAME_MU true [get_debug_cores u_ila_0]
set_property ALL_PROBE_SAME_MU_CNT 1 [get_debug_cores u_ila_0]
set_property C_ADV_TRIGGER false [get_debug_cores u_ila_0]
set_property C_DATA_DEPTH 4096 [get_debug_cores u_ila_0]
set_property C_EN_STRG_QUAL false [get_debug_cores u_ila_0]
set_property C_INPUT_PIPE_STAGES 2 [get_debug_cores u_ila_0]
set_property C_TRIGIN_EN false [get_debug_cores u_ila_0]
set_property C_TRIGOUT_EN false [get_debug_cores u_ila_0]
set_property port_width 1 [get_debug_ports u_ila_0/clk]
connect_debug_port u_ila_0/clk [get_nets [list {OTU2_Ports_inst/GT_Ports/GT_1.GT_Port1_inst/inst/gen_gtwizard_gtye4_top.gtwizard_ultrascale_0_gtwizard_gtye4_inst/gen_gtwizard_gtye4.gen_rx_user_clocking_internal.gen_single_instance.gtwiz_userclk_rx_inst/gtwiz_userclk_rx_usrclk_out[0]}]]
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe0]
set_property port_width 64 [get_debug_ports u_ila_0/probe0]
connect_debug_port u_ila_0/probe0 [get_nets [list {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[0]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[1]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[2]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[3]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[4]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[5]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[6]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[7]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[8]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[9]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[10]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[11]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[12]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[13]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[14]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[15]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[16]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[17]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[18]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[19]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[20]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[21]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[22]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[23]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[24]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[25]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[26]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[27]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[28]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[29]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[30]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[31]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[32]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[33]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[34]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[35]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[36]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[37]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[38]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[39]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[40]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[41]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[42]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[43]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[44]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[45]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[46]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[47]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[48]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[49]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[50]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[51]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[52]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[53]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[54]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[55]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[56]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[57]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[58]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[59]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[60]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[61]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[62]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/i_descr_data[63]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe1]
set_property port_width 64 [get_debug_ports u_ila_0/probe1]
connect_debug_port u_ila_0/probe1 [get_nets [list {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[0]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[1]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[2]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[3]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[4]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[5]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[6]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[7]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[8]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[9]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[10]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[11]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[12]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[13]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[14]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[15]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[16]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[17]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[18]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[19]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[20]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[21]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[22]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[23]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[24]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[25]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[26]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[27]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[28]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[29]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[30]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[31]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[32]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[33]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[34]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[35]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[36]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[37]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[38]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[39]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[40]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[41]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[42]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[43]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[44]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[45]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[46]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[47]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[48]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[49]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[50]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[51]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[52]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[53]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[54]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[55]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[56]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[57]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[58]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[59]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[60]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[61]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[62]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/o_descr_data[63]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe2]
set_property port_width 1 [get_debug_ports u_ila_0/probe2]
connect_debug_port u_ila_0/probe2 [get_nets [list {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/aligned}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe3]
set_property port_width 1 [get_debug_ports u_ila_0/probe3]
connect_debug_port u_ila_0/probe3 [get_nets [list {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/aligned_DS}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe4]
set_property port_width 1 [get_debug_ports u_ila_0/probe4]
connect_debug_port u_ila_0/probe4 [get_nets [list {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/aligned_per_frame}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe5]
set_property port_width 1 [get_debug_ports u_ila_0/probe5]
connect_debug_port u_ila_0/probe5 [get_nets [list {OTU2_Ports_inst/OTU_interface[0].OTU_inst/descrambler_inst/aligned_per_frame_DS}]]
create_debug_core u_ila_1 ila
set_property ALL_PROBE_SAME_MU true [get_debug_cores u_ila_1]
set_property ALL_PROBE_SAME_MU_CNT 1 [get_debug_cores u_ila_1]
set_property C_ADV_TRIGGER false [get_debug_cores u_ila_1]
set_property C_DATA_DEPTH 4096 [get_debug_cores u_ila_1]
set_property C_EN_STRG_QUAL false [get_debug_cores u_ila_1]
set_property C_INPUT_PIPE_STAGES 2 [get_debug_cores u_ila_1]
set_property C_TRIGIN_EN false [get_debug_cores u_ila_1]
set_property C_TRIGOUT_EN false [get_debug_cores u_ila_1]
set_property port_width 1 [get_debug_ports u_ila_1/clk]
connect_debug_port u_ila_1/clk [get_nets [list {OTU2_Ports_inst/GT_Ports/GT_1.GT_Port1_inst/inst/gen_gtwizard_gtye4_top.gtwizard_ultrascale_0_gtwizard_gtye4_inst/gen_gtwizard_gtye4.gen_tx_user_clocking_internal.gen_single_instance.gtwiz_userclk_tx_inst/gtwiz_userclk_tx_usrclk_out[0]}]]
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe0]
set_property port_width 64 [get_debug_ports u_ila_1/probe0]
connect_debug_port u_ila_1/probe0 [get_nets [list {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[0]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[1]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[2]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[3]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[4]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[5]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[6]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[7]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[8]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[9]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[10]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[11]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[12]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[13]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[14]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[15]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[16]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[17]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[18]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[19]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[20]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[21]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[22]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[23]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[24]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[25]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[26]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[27]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[28]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[29]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[30]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[31]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[32]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[33]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[34]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[35]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[36]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[37]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[38]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[39]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[40]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[41]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[42]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[43]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[44]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[45]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[46]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[47]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[48]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[49]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[50]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[51]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[52]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[53]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[54]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[55]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[56]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[57]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[58]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[59]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[60]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[61]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[62]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/i_data_in[63]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe1]
set_property port_width 64 [get_debug_ports u_ila_1/probe1]
connect_debug_port u_ila_1/probe1 [get_nets [list {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[0]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[1]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[2]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[3]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[4]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[5]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[6]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[7]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[8]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[9]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[10]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[11]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[12]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[13]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[14]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[15]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[16]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[17]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[18]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[19]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[20]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[21]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[22]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[23]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[24]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[25]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[26]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[27]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[28]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[29]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[30]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[31]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[32]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[33]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[34]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[35]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[36]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[37]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[38]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[39]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[40]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[41]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[42]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[43]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[44]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[45]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[46]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[47]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[48]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[49]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[50]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[51]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[52]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[53]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[54]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[55]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[56]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[57]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[58]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[59]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[60]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[61]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[62]} {OTU2_Ports_inst/OTU_interface[0].OTU_inst/scrambler_mod/o_scr_data[63]}]]
set_property C_CLK_INPUT_FREQ_HZ 300000000 [get_debug_cores dbg_hub]
set_property C_ENABLE_CLK_DIVIDER false [get_debug_cores dbg_hub]
set_property C_USER_SCAN_CHAIN 1 [get_debug_cores dbg_hub]
connect_debug_port dbg_hub/clk [get_nets syspll_clk250]
