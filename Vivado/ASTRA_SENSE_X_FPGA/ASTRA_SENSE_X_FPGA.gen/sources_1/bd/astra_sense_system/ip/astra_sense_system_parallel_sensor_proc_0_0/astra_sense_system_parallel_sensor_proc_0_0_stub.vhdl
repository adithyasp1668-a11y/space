-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.2 (win64) Build 6713330 Sat Nov 07 01:26:36 MST 2026
-- Date        : Sun Dec 13 09:01:09 2026
-- Host        : LAPTOP-70IF8N9M running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/ashik/ASTRA_SENSE_X_FPGA/ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ip/astra_sense_system_parallel_sensor_proc_0_0/astra_sense_system_parallel_sensor_proc_0_0_stub.vhdl
-- Design      : astra_sense_system_parallel_sensor_proc_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity astra_sense_system_parallel_sensor_proc_0_0 is
  Port ( 
    clk : in STD_LOGIC;
    resetn : in STD_LOGIC;
    zone_in : in STD_LOGIC_VECTOR ( 3 downto 0 );
    zone_broken : out STD_LOGIC_VECTOR ( 3 downto 0 );
    any_damage : out STD_LOGIC
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of astra_sense_system_parallel_sensor_proc_0_0 : entity is "astra_sense_system_parallel_sensor_proc_0_0,parallel_sensor_processor,{}";
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of astra_sense_system_parallel_sensor_proc_0_0 : entity is "astra_sense_system_parallel_sensor_proc_0_0,parallel_sensor_processor,{x_ipProduct=Vivado 2026.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=parallel_sensor_processor,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of astra_sense_system_parallel_sensor_proc_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of astra_sense_system_parallel_sensor_proc_0_0 : entity is "module_ref";
end astra_sense_system_parallel_sensor_proc_0_0;

architecture stub of astra_sense_system_parallel_sensor_proc_0_0 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "clk,resetn,zone_in[3:0],zone_broken[3:0],any_damage";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of clk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_RESET resetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN astra_sense_system_clk_0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of resetn : signal is "xilinx.com:signal:reset:1.0 resetn RST";
  attribute X_INTERFACE_MODE of resetn : signal is "slave";
  attribute X_INTERFACE_PARAMETER of resetn : signal is "XIL_INTERFACENAME resetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of stub : architecture is "parallel_sensor_processor,Vivado 2026.2";
begin
end;
