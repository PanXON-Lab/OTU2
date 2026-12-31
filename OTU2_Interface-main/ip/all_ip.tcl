##################################################################
# CHECK VIVADO VERSION
##################################################################

set scripts_vivado_version 2022.1
set current_vivado_version [version -short]

if { [string first $scripts_vivado_version $current_vivado_version] == -1 } {
  catch {common::send_msg_id "IPS_TCL-100" "ERROR" "This script was generated using Vivado <$scripts_vivado_version> and is being run in <$current_vivado_version> of Vivado. Please run the script in Vivado <$scripts_vivado_version> then open the design in Vivado <$current_vivado_version>. Upgrade the design by running \"Tools => Report => Report IP Status...\", then run write_ip_tcl to create an updated script."}
  return 1
}

##################################################################
# START
##################################################################

# To test this script, run the following commands from Vivado Tcl console:
# source all_ip.tcl
# If there is no project opened, this script will create a
# project, but make sure you do not have an existing project
# <./OSU_KU5P/OSU_KU5P.xpr> in the current working folder.

set list_projs [get_projects -quiet]
if { $list_projs eq "" } {
  create_project OSU_KU5P OSU_KU5P -part xcku5p-ffvb676-1-i
  set_property target_language Verilog [current_project]
  set_property simulator_language Mixed [current_project]
}

##################################################################
# CHECK IPs
##################################################################

set bCheckIPs 1
set bCheckIPsPassed 1
if { $bCheckIPs == 1 } {
  set list_check_ips { xilinx.com:ip:fifo_generator:13.2 xilinx.com:ip:gtwizard_ultrascale:1.7 xilinx.com:ip:vio:3.0 xilinx.com:ip:xxv_ethernet:4.1 xilinx.com:ip:clk_wiz:6.0 xilinx.com:ip:ila:6.2 xilinx.com:ip:rs_decoder:9.0 xilinx.com:ip:rs_encoder:9.0 }
  set list_ips_missing ""
  common::send_msg_id "IPS_TCL-1001" "INFO" "Checking if the following IPs exist in the project's IP catalog: $list_check_ips ."

  foreach ip_vlnv $list_check_ips {
  set ip_obj [get_ipdefs -all $ip_vlnv]
  if { $ip_obj eq "" } {
    lappend list_ips_missing $ip_vlnv
    }
  }

  if { $list_ips_missing ne "" } {
    catch {common::send_msg_id "IPS_TCL-105" "ERROR" "The following IPs are not found in the IP Catalog:\n  $list_ips_missing\n\nResolution: Please add the repository containing the IP(s) to the project." }
    set bCheckIPsPassed 0
  }
}

if { $bCheckIPsPassed != 1 } {
  common::send_msg_id "IPS_TCL-102" "WARNING" "Will not continue with creation of design due to the error(s) above."
  return 1
}


##################################################################
# CREATE IP GT_OTU_2_Ports
##################################################################

set GT_OTU_2_Ports [create_ip -name gtwizard_ultrascale -vendor xilinx.com -library ip -version 1.7 -module_name GT_OTU_2_Ports]

set_property -dict { 
  CONFIG.CHANNEL_ENABLE {X0Y10 X0Y9}
  CONFIG.TX_MASTER_CHANNEL {X0Y10}
  CONFIG.RX_MASTER_CHANNEL {X0Y10}
  CONFIG.TX_REFCLK_FREQUENCY {156.25}
  CONFIG.TX_USER_DATA_WIDTH {64}
  CONFIG.TX_INT_DATA_WIDTH {64}
  CONFIG.TX_QPLL_FRACN_NUMERATOR {9019431}
  CONFIG.RX_REFCLK_FREQUENCY {156.25}
  CONFIG.RX_USER_DATA_WIDTH {64}
  CONFIG.RX_INT_DATA_WIDTH {64}
  CONFIG.RX_QPLL_FRACN_NUMERATOR {9019431}
  CONFIG.RX_REFCLK_SOURCE {}
  CONFIG.LOCATE_TX_USER_CLOCKING {CORE}
  CONFIG.LOCATE_RX_USER_CLOCKING {CORE}
  CONFIG.PRESET {GTY-OTU2}
  CONFIG.TXPROGDIV_FREQ_VAL {167.328125}
  CONFIG.FREERUN_FREQUENCY {125}
} [get_ips GT_OTU_2_Ports]

set_property -dict { 
  GENERATE_SYNTH_CHECKPOINT {0}
} $GT_OTU_2_Ports

##################################################################

##################################################################
# CREATE IP GT_Port2
##################################################################

set GT_Port2 [create_ip -name gtwizard_ultrascale -vendor xilinx.com -library ip -version 1.7 -module_name GT_Port2]

set_property -dict { 
  CONFIG.CHANNEL_ENABLE {X0Y10}
  CONFIG.TX_MASTER_CHANNEL {X0Y10}
  CONFIG.RX_MASTER_CHANNEL {X0Y10}
  CONFIG.LOCATE_COMMON {EXAMPLE_DESIGN}
  CONFIG.TX_REFCLK_FREQUENCY {156.25}
  CONFIG.TX_USER_DATA_WIDTH {64}
  CONFIG.TX_INT_DATA_WIDTH {64}
  CONFIG.TX_QPLL_FRACN_NUMERATOR {9019431}
  CONFIG.RX_REFCLK_FREQUENCY {156.25}
  CONFIG.RX_USER_DATA_WIDTH {64}
  CONFIG.RX_INT_DATA_WIDTH {64}
  CONFIG.RX_QPLL_FRACN_NUMERATOR {9019431}
  CONFIG.RX_REFCLK_SOURCE {X0Y10 clk1}
  CONFIG.TX_REFCLK_SOURCE {X0Y10 clk1}
  CONFIG.LOCATE_TX_USER_CLOCKING {CORE}
  CONFIG.LOCATE_RX_USER_CLOCKING {CORE}
  CONFIG.PRESET {GTY-OTU2}
  CONFIG.TXPROGDIV_FREQ_VAL {167.328125}
  CONFIG.FREERUN_FREQUENCY {125}
} [get_ips GT_Port2]

set_property -dict { 
  GENERATE_SYNTH_CHECKPOINT {0}
} $GT_Port2

##################################################################

##################################################################
# CREATE IP ila_1
##################################################################

set ila_1 [create_ip -name ila -vendor xilinx.com -library ip -version 6.2 -module_name ila_1]

set_property -dict { 
  CONFIG.C_PROBE4_WIDTH {64}
  CONFIG.C_PROBE0_WIDTH {64}
  CONFIG.C_DATA_DEPTH {4096}
  CONFIG.C_NUM_OF_PROBES {6}
  CONFIG.C_INPUT_PIPE_STAGES {2}
} [get_ips ila_1]

set_property -dict { 
  GENERATE_SYNTH_CHECKPOINT {0}
} $ila_1

##################################################################

##################################################################
# CREATE IP GT_Port3
##################################################################

set GT_Port3 [create_ip -name gtwizard_ultrascale -vendor xilinx.com -library ip -version 1.7 -module_name GT_Port3]

set_property -dict { 
  CONFIG.CHANNEL_ENABLE {X0Y9}
  CONFIG.TX_MASTER_CHANNEL {X0Y9}
  CONFIG.RX_MASTER_CHANNEL {X0Y9}
  CONFIG.LOCATE_COMMON {EXAMPLE_DESIGN}
  CONFIG.TX_REFCLK_FREQUENCY {156.25}
  CONFIG.TX_USER_DATA_WIDTH {64}
  CONFIG.TX_INT_DATA_WIDTH {64}
  CONFIG.TX_QPLL_FRACN_NUMERATOR {9019431}
  CONFIG.RX_REFCLK_FREQUENCY {156.25}
  CONFIG.RX_USER_DATA_WIDTH {64}
  CONFIG.RX_INT_DATA_WIDTH {64}
  CONFIG.RX_QPLL_FRACN_NUMERATOR {9019431}
  CONFIG.RX_REFCLK_SOURCE {X0Y9 clk1}
  CONFIG.TX_REFCLK_SOURCE {X0Y9 clk1}
  CONFIG.LOCATE_TX_USER_CLOCKING {CORE}
  CONFIG.LOCATE_RX_USER_CLOCKING {CORE}
  CONFIG.PRESET {GTY-OTU2}
  CONFIG.TXPROGDIV_FREQ_VAL {167.328125}
  CONFIG.FREERUN_FREQUENCY {125}
} [get_ips GT_Port3]

set_property -dict { 
  GENERATE_SYNTH_CHECKPOINT {0}
} $GT_Port3

##################################################################

##################################################################
# CREATE IP OTU_GT_4_Ports
##################################################################

set OTU_GT_4_Ports [create_ip -name gtwizard_ultrascale -vendor xilinx.com -library ip -version 1.7 -module_name OTU_GT_4_Ports]

set_property -dict { 
  CONFIG.CHANNEL_ENABLE {X0Y11 X0Y10 X0Y9 X0Y8}
  CONFIG.TX_MASTER_CHANNEL {X0Y11}
  CONFIG.RX_MASTER_CHANNEL {X0Y11}
  CONFIG.TX_REFCLK_FREQUENCY {156.25}
  CONFIG.TX_USER_DATA_WIDTH {64}
  CONFIG.TX_INT_DATA_WIDTH {64}
  CONFIG.TX_QPLL_FRACN_NUMERATOR {9019431}
  CONFIG.RX_REFCLK_FREQUENCY {156.25}
  CONFIG.RX_USER_DATA_WIDTH {64}
  CONFIG.RX_INT_DATA_WIDTH {64}
  CONFIG.RX_QPLL_FRACN_NUMERATOR {9019431}
  CONFIG.RX_CB_MAX_LEVEL {2}
  CONFIG.RX_REFCLK_SOURCE {}
  CONFIG.LOCATE_TX_USER_CLOCKING {CORE}
  CONFIG.LOCATE_RX_USER_CLOCKING {CORE}
  CONFIG.PRESET {GTY-OTU2}
  CONFIG.TXPROGDIV_FREQ_VAL {167.328125}
  CONFIG.FREERUN_FREQUENCY {125}
} [get_ips OTU_GT_4_Ports]

set_property -dict { 
  GENERATE_SYNTH_CHECKPOINT {0}
} $OTU_GT_4_Ports

##################################################################

##################################################################
# CREATE IP VIO_RST_OTU_Ports
##################################################################

set VIO_RST_OTU_Ports [create_ip -name vio -vendor xilinx.com -library ip -version 3.0 -module_name VIO_RST_OTU_Ports]

set_property -dict { 
  CONFIG.C_PROBE_OUT5_WIDTH {4}
  CONFIG.C_PROBE_OUT4_WIDTH {4}
  CONFIG.C_PROBE_OUT3_WIDTH {4}
  CONFIG.C_PROBE_OUT2_WIDTH {4}
  CONFIG.C_PROBE_OUT1_WIDTH {4}
  CONFIG.C_PROBE_OUT0_WIDTH {4}
  CONFIG.C_NUM_PROBE_OUT {6}
  CONFIG.C_EN_PROBE_IN_ACTIVITY {0}
  CONFIG.C_NUM_PROBE_IN {0}
} [get_ips VIO_RST_OTU_Ports]

set_property -dict { 
  GENERATE_SYNTH_CHECKPOINT {0}
} $VIO_RST_OTU_Ports

##################################################################


##################################################################
# CREATE IP clk_wiz_0
##################################################################

set clk_wiz_0 [create_ip -name clk_wiz -vendor xilinx.com -library ip -version 6.0 -module_name clk_wiz_0]

set_property -dict { 
  CONFIG.PRIM_IN_FREQ {100.000}
  CONFIG.PHASESHIFT_MODE {WAVEFORM}
  CONFIG.CLKIN1_JITTER_PS {100.0}
  CONFIG.CLKOUT2_USED {true}
  CONFIG.CLKOUT3_USED {true}
  CONFIG.NUM_OUT_CLKS {3}
  CONFIG.CLK_OUT1_PORT {clk_250}
  CONFIG.CLK_OUT3_PORT {clk_156m25}
  CONFIG.CLKOUT1_REQUESTED_OUT_FREQ {250}
  CONFIG.CLKOUT2_REQUESTED_OUT_FREQ {125.000}
  CONFIG.CLKOUT3_REQUESTED_OUT_FREQ {156.25}
  CONFIG.PRIM_SOURCE {Differential_clock_capable_pin}
  CONFIG.CLKOUT1_DRIVES {BUFG}
  CONFIG.CLKOUT2_DRIVES {BUFG}
  CONFIG.CLKOUT3_DRIVES {BUFG}
  CONFIG.FEEDBACK_SOURCE {FDBK_AUTO}
  CONFIG.MMCM_DIVCLK_DIVIDE {1}
  CONFIG.MMCM_CLKFBOUT_MULT_F {12.500}
  CONFIG.MMCM_CLKIN1_PERIOD {10.000}
  CONFIG.MMCM_CLKIN2_PERIOD {10.000}
  CONFIG.MMCM_CLKOUT0_DIVIDE_F {5.000}
  CONFIG.MMCM_CLKOUT1_DIVIDE {10}
  CONFIG.MMCM_CLKOUT2_DIVIDE {8}
  CONFIG.CLKOUT1_JITTER {94.797}
  CONFIG.CLKOUT1_PHASE_ERROR {84.520}
  CONFIG.CLKOUT2_JITTER {107.502}
  CONFIG.CLKOUT2_PHASE_ERROR {84.520}
  CONFIG.CLKOUT3_JITTER {103.224}
  CONFIG.CLKOUT3_PHASE_ERROR {84.520}
} [get_ips clk_wiz_0]

set_property -dict { 
  GENERATE_SYNTH_CHECKPOINT {0}
} $clk_wiz_0

##################################################################


##################################################################
# CREATE IP fifo_generator_11
##################################################################

set fifo_generator_11 [create_ip -name fifo_generator -vendor xilinx.com -library ip -version 13.2 -module_name fifo_generator_11]

set_property -dict { 
  CONFIG.Fifo_Implementation {Independent_Clocks_Block_RAM}
  CONFIG.Input_Data_Width {67}
  CONFIG.Input_Depth {32}
  CONFIG.Output_Data_Width {67}
  CONFIG.Output_Depth {32}
  CONFIG.Reset_Type {Asynchronous_Reset}
  CONFIG.Full_Flags_Reset_Value {1}
  CONFIG.Valid_Flag {true}
  CONFIG.Data_Count_Width {5}
  CONFIG.Write_Data_Count_Width {5}
  CONFIG.Read_Data_Count_Width {5}
  CONFIG.Full_Threshold_Assert_Value {29}
  CONFIG.Full_Threshold_Negate_Value {28}
  CONFIG.Enable_Safety_Circuit {true}
} [get_ips fifo_generator_11]

set_property -dict { 
  GENERATE_SYNTH_CHECKPOINT {0}
} $fifo_generator_11

##################################################################

##################################################################
# CREATE IP gtwizard_ultrascale_0
##################################################################

set gtwizard_ultrascale_0 [create_ip -name gtwizard_ultrascale -vendor xilinx.com -library ip -version 1.7 -module_name gtwizard_ultrascale_0]

set_property -dict { 
  CONFIG.CHANNEL_ENABLE {X0Y11}
  CONFIG.TX_MASTER_CHANNEL {X0Y11}
  CONFIG.RX_MASTER_CHANNEL {X0Y11}
  CONFIG.TX_LINE_RATE {10.709}
  CONFIG.TX_REFCLK_FREQUENCY {156.25}
  CONFIG.TX_USER_DATA_WIDTH {64}
  CONFIG.TX_INT_DATA_WIDTH {64}
  CONFIG.TX_QPLL_FRACN_NUMERATOR {9019431}
  CONFIG.RX_LINE_RATE {10.709}
  CONFIG.RX_REFCLK_FREQUENCY {156.25}
  CONFIG.RX_USER_DATA_WIDTH {64}
  CONFIG.RX_INT_DATA_WIDTH {64}
  CONFIG.RX_QPLL_FRACN_NUMERATOR {9019431}
  CONFIG.RX_JTOL_FC {6.4241152}
  CONFIG.ENABLE_OPTIONAL_PORTS {qpll0lock_out}
  CONFIG.RX_REFCLK_SOURCE {X0Y11 clk1}
  CONFIG.TX_REFCLK_SOURCE {X0Y11 clk1}
  CONFIG.LOCATE_TX_USER_CLOCKING {CORE}
  CONFIG.LOCATE_RX_USER_CLOCKING {CORE}
  CONFIG.TXPROGDIV_FREQ_VAL {167.328125}
  CONFIG.FREERUN_FREQUENCY {125}
} [get_ips gtwizard_ultrascale_0]

set_property -dict { 
  GENERATE_SYNTH_CHECKPOINT {0}
} $gtwizard_ultrascale_0

##################################################################

##################################################################
# CREATE IP gtwizard_ultrascale_1
##################################################################

set gtwizard_ultrascale_1 [create_ip -name gtwizard_ultrascale -vendor xilinx.com -library ip -version 1.7 -module_name gtwizard_ultrascale_1]

set_property -dict { 
  CONFIG.CHANNEL_ENABLE {X0Y8}
  CONFIG.TX_MASTER_CHANNEL {X0Y8}
  CONFIG.RX_MASTER_CHANNEL {X0Y8}
  CONFIG.LOCATE_COMMON {EXAMPLE_DESIGN}
  CONFIG.TX_REFCLK_FREQUENCY {156.25}
  CONFIG.TX_USER_DATA_WIDTH {64}
  CONFIG.TX_INT_DATA_WIDTH {64}
  CONFIG.TX_QPLL_FRACN_NUMERATOR {9019431}
  CONFIG.RX_REFCLK_FREQUENCY {156.25}
  CONFIG.RX_USER_DATA_WIDTH {64}
  CONFIG.RX_INT_DATA_WIDTH {64}
  CONFIG.RX_QPLL_FRACN_NUMERATOR {9019431}
  CONFIG.RX_REFCLK_SOURCE {X0Y8 clk1}
  CONFIG.TX_REFCLK_SOURCE {X0Y8 clk1}
  CONFIG.LOCATE_TX_USER_CLOCKING {CORE}
  CONFIG.LOCATE_RX_USER_CLOCKING {CORE}
  CONFIG.PRESET {GTY-OTU2}
  CONFIG.TXPROGDIV_FREQ_VAL {167.328125}
  CONFIG.FREERUN_FREQUENCY {125}
} [get_ips gtwizard_ultrascale_1]

set_property -dict { 
  GENERATE_SYNTH_CHECKPOINT {0}
} $gtwizard_ultrascale_1

##################################################################

##################################################################
# CREATE IP gtwizard_ultrascale_2
##################################################################

set gtwizard_ultrascale_2 [create_ip -name gtwizard_ultrascale -vendor xilinx.com -library ip -version 1.7 -module_name gtwizard_ultrascale_2]

set_property -dict { 
  CONFIG.CHANNEL_ENABLE {X0Y12}
  CONFIG.TX_MASTER_CHANNEL {X0Y12}
  CONFIG.RX_MASTER_CHANNEL {X0Y12}
  CONFIG.LOCATE_TX_USER_CLOCKING {CORE}
  CONFIG.LOCATE_RX_USER_CLOCKING {CORE}
  CONFIG.PRESET {GTY-10GBASE-R}
  CONFIG.FREERUN_FREQUENCY {125}
} [get_ips gtwizard_ultrascale_2]

set_property -dict { 
  GENERATE_SYNTH_CHECKPOINT {0}
} $gtwizard_ultrascale_2

##################################################################


##################################################################
# CREATE IP rs_decoder
##################################################################

set rs_decoder [create_ip -name rs_decoder -vendor xilinx.com -library ip -version 9.0 -module_name rs_decoder]

set_property -dict { 
  CONFIG.Code_Specification {G.709}
  CONFIG.Field_Polynomial {285}
  CONFIG.Symbols_Per_Block {255}
  CONFIG.Data_Symbols {239}
  CONFIG.Output_Check_Symbols {false}
  CONFIG.Self_Recovering {true}
  CONFIG.aresetn {true}
  CONFIG.erase {false}
  CONFIG.Error_Statistics {false}
  CONFIG.Marker_Bits {false}
} [get_ips rs_decoder]

set_property -dict { 
  GENERATE_SYNTH_CHECKPOINT {0}
} $rs_decoder

##################################################################

##################################################################
# CREATE IP rs_encoder
##################################################################

set rs_encoder [create_ip -name rs_encoder -vendor xilinx.com -library ip -version 9.0 -module_name rs_encoder]

set_property -dict { 
  CONFIG.Code_Specification {G_709}
  CONFIG.Field_Polynomial {285}
  CONFIG.Symbol_Per_Block {255}
  CONFIG.Data_Symbols {239}
  CONFIG.aresetn {true}
} [get_ips rs_encoder]

set_property -dict { 
  GENERATE_SYNTH_CHECKPOINT {0}
} $rs_encoder

##################################################################

##################################################################
# CREATE IP vio_ctrl_2
##################################################################

set vio_ctrl_2 [create_ip -name vio -vendor xilinx.com -library ip -version 3.0 -module_name vio_ctrl_2]

set_property -dict { 
  CONFIG.C_PROBE_OUT8_INIT_VAL {0x02}
  CONFIG.C_PROBE_OUT8_WIDTH {8}
  CONFIG.C_NUM_PROBE_OUT {9}
  CONFIG.C_EN_PROBE_IN_ACTIVITY {0}
  CONFIG.C_NUM_PROBE_IN {0}
} [get_ips vio_ctrl_2]

set_property -dict { 
  GENERATE_SYNTH_CHECKPOINT {0}
} $vio_ctrl_2

##################################################################
