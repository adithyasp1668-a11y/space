-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.2 (win64) Build 6713330 Sat Nov 07 01:26:36 MST 2026
-- Date        : Sun Dec 13 09:01:09 2026
-- Host        : LAPTOP-70IF8N9M running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/ashik/ASTRA_SENSE_X_FPGA/ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ip/astra_sense_system_parallel_sensor_proc_0_0/astra_sense_system_parallel_sensor_proc_0_0_sim_netlist.vhdl
-- Design      : astra_sense_system_parallel_sensor_proc_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity astra_sense_system_parallel_sensor_proc_0_0_parallel_sensor_processor is
  port (
    zone_broken : out STD_LOGIC_VECTOR ( 3 downto 0 );
    any_damage : out STD_LOGIC;
    zone_in : in STD_LOGIC_VECTOR ( 3 downto 0 );
    clk : in STD_LOGIC;
    resetn : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of astra_sense_system_parallel_sensor_proc_0_0_parallel_sensor_processor : entity is "parallel_sensor_processor";
end astra_sense_system_parallel_sensor_proc_0_0_parallel_sensor_processor;

architecture STRUCTURE of astra_sense_system_parallel_sensor_proc_0_0_parallel_sensor_processor is
  signal p_0_in : STD_LOGIC;
  signal sync_stage1 : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \^zone_broken\ : STD_LOGIC_VECTOR ( 3 downto 0 );
begin
  zone_broken(3 downto 0) <= \^zone_broken\(3 downto 0);
\any_damage__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \^zone_broken\(1),
      I1 => \^zone_broken\(0),
      I2 => \^zone_broken\(3),
      I3 => \^zone_broken\(2),
      O => any_damage
    );
\sync_stage1_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => zone_in(0),
      Q => sync_stage1(0),
      R => p_0_in
    );
\sync_stage1_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => zone_in(1),
      Q => sync_stage1(1),
      R => p_0_in
    );
\sync_stage1_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => zone_in(2),
      Q => sync_stage1(2),
      R => p_0_in
    );
\sync_stage1_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => zone_in(3),
      Q => sync_stage1(3),
      R => p_0_in
    );
\sync_stage2[3]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => resetn,
      O => p_0_in
    );
\sync_stage2_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => sync_stage1(0),
      Q => \^zone_broken\(0),
      R => p_0_in
    );
\sync_stage2_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => sync_stage1(1),
      Q => \^zone_broken\(1),
      R => p_0_in
    );
\sync_stage2_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => sync_stage1(2),
      Q => \^zone_broken\(2),
      R => p_0_in
    );
\sync_stage2_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => sync_stage1(3),
      Q => \^zone_broken\(3),
      R => p_0_in
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity astra_sense_system_parallel_sensor_proc_0_0 is
  port (
    clk : in STD_LOGIC;
    resetn : in STD_LOGIC;
    zone_in : in STD_LOGIC_VECTOR ( 3 downto 0 );
    zone_broken : out STD_LOGIC_VECTOR ( 3 downto 0 );
    any_damage : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of astra_sense_system_parallel_sensor_proc_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of astra_sense_system_parallel_sensor_proc_0_0 : entity is "astra_sense_system_parallel_sensor_proc_0_0,parallel_sensor_processor,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of astra_sense_system_parallel_sensor_proc_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of astra_sense_system_parallel_sensor_proc_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of astra_sense_system_parallel_sensor_proc_0_0 : entity is "parallel_sensor_processor,Vivado 2026.2";
end astra_sense_system_parallel_sensor_proc_0_0;

architecture STRUCTURE of astra_sense_system_parallel_sensor_proc_0_0 is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of clk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_RESET resetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN astra_sense_system_clk_0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of resetn : signal is "xilinx.com:signal:reset:1.0 resetn RST";
  attribute X_INTERFACE_MODE of resetn : signal is "slave";
  attribute X_INTERFACE_PARAMETER of resetn : signal is "XIL_INTERFACENAME resetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
inst: entity work.astra_sense_system_parallel_sensor_proc_0_0_parallel_sensor_processor
     port map (
      any_damage => any_damage,
      clk => clk,
      resetn => resetn,
      zone_broken(3 downto 0) => zone_broken(3 downto 0),
      zone_in(3 downto 0) => zone_in(3 downto 0)
    );
end STRUCTURE;
