// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.2 (win64) Build 6713330 Sat Nov 07 01:26:36 MST 2026
// Date        : Sun Dec 13 09:01:09 2026
// Host        : LAPTOP-70IF8N9M running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/ashik/ASTRA_SENSE_X_FPGA/ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ip/astra_sense_system_parallel_sensor_proc_0_0/astra_sense_system_parallel_sensor_proc_0_0_sim_netlist.v
// Design      : astra_sense_system_parallel_sensor_proc_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "astra_sense_system_parallel_sensor_proc_0_0,parallel_sensor_processor,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "parallel_sensor_processor,Vivado 2026.2" *) 
(* NotValidForBitStream *)
module astra_sense_system_parallel_sensor_proc_0_0
   (clk,
    resetn,
    zone_in,
    zone_broken,
    any_damage);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_RESET resetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN astra_sense_system_clk_0, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 resetn RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME resetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input resetn;
  input [3:0]zone_in;
  output [3:0]zone_broken;
  output any_damage;

  wire any_damage;
  wire clk;
  wire resetn;
  wire [3:0]zone_broken;
  wire [3:0]zone_in;

  astra_sense_system_parallel_sensor_proc_0_0_parallel_sensor_processor inst
       (.any_damage(any_damage),
        .clk(clk),
        .resetn(resetn),
        .zone_broken(zone_broken),
        .zone_in(zone_in));
endmodule

(* ORIG_REF_NAME = "parallel_sensor_processor" *) 
module astra_sense_system_parallel_sensor_proc_0_0_parallel_sensor_processor
   (zone_broken,
    any_damage,
    zone_in,
    clk,
    resetn);
  output [3:0]zone_broken;
  output any_damage;
  input [3:0]zone_in;
  input clk;
  input resetn;

  wire any_damage;
  wire clk;
  wire p_0_in;
  wire resetn;
  wire [3:0]sync_stage1;
  wire [3:0]zone_broken;
  wire [3:0]zone_in;

  LUT4 #(
    .INIT(16'hFFFE)) 
    any_damage__0
       (.I0(zone_broken[1]),
        .I1(zone_broken[0]),
        .I2(zone_broken[3]),
        .I3(zone_broken[2]),
        .O(any_damage));
  FDRE \sync_stage1_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(zone_in[0]),
        .Q(sync_stage1[0]),
        .R(p_0_in));
  FDRE \sync_stage1_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(zone_in[1]),
        .Q(sync_stage1[1]),
        .R(p_0_in));
  FDRE \sync_stage1_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(zone_in[2]),
        .Q(sync_stage1[2]),
        .R(p_0_in));
  FDRE \sync_stage1_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(zone_in[3]),
        .Q(sync_stage1[3]),
        .R(p_0_in));
  LUT1 #(
    .INIT(2'h1)) 
    \sync_stage2[3]_i_1 
       (.I0(resetn),
        .O(p_0_in));
  FDRE \sync_stage2_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(sync_stage1[0]),
        .Q(zone_broken[0]),
        .R(p_0_in));
  FDRE \sync_stage2_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(sync_stage1[1]),
        .Q(zone_broken[1]),
        .R(p_0_in));
  FDRE \sync_stage2_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(sync_stage1[2]),
        .Q(zone_broken[2]),
        .R(p_0_in));
  FDRE \sync_stage2_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(sync_stage1[3]),
        .Q(zone_broken[3]),
        .R(p_0_in));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
