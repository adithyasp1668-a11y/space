// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.2 (win64) Build 6713330 Sat Nov 07 01:26:36 MST 2026
// Date        : Sun Dec 13 09:01:09 2026
// Host        : LAPTOP-70IF8N9M running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/ashik/ASTRA_SENSE_X_FPGA/ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ip/astra_sense_system_parallel_sensor_proc_0_0/astra_sense_system_parallel_sensor_proc_0_0_stub.v
// Design      : astra_sense_system_parallel_sensor_proc_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "astra_sense_system_parallel_sensor_proc_0_0,parallel_sensor_processor,{}" *) (* CORE_GENERATION_INFO = "astra_sense_system_parallel_sensor_proc_0_0,parallel_sensor_processor,{x_ipProduct=Vivado 2026.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=parallel_sensor_processor,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) 
(* IP_DEFINITION_SOURCE = "module_ref" *) (* X_CORE_INFO = "parallel_sensor_processor,Vivado 2026.2" *) 
module astra_sense_system_parallel_sensor_proc_0_0(clk, resetn, zone_in, zone_broken, any_damage)
/* synthesis syn_black_box black_box_pad_pin="resetn,zone_in[3:0],zone_broken[3:0],any_damage" */
/* synthesis syn_force_seq_prim="clk" */;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_RESET resetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN astra_sense_system_clk_0, INSERT_VIP 0" *) input clk /* synthesis syn_isclock = 1 */;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 resetn RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME resetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input resetn;
  input [3:0]zone_in;
  output [3:0]zone_broken;
  output any_damage;
endmodule
