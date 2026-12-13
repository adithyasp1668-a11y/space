vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xilinx_vip
vlib modelsim_lib/msim/axi_infrastructure_v1_2_0
vlib modelsim_lib/msim/axi_vip_v1_1_24
vlib modelsim_lib/msim/processing_system7_vip_v1_0_26
vlib modelsim_lib/msim/xil_defaultlib
vlib modelsim_lib/msim/axi_lite_ipif_v3_1_0
vlib modelsim_lib/msim/interrupt_control_v3_2_0
vlib modelsim_lib/msim/axi_gpio_v2_0_38
vlib modelsim_lib/msim/sc_util_v1_1_0
vlib modelsim_lib/msim/proc_sys_reset_v5_0_18
vlib modelsim_lib/msim/sc_ultralite_v1_0_2
vlib modelsim_lib/msim/sc_mmu_v1_0_17
vlib modelsim_lib/msim/sc_transaction_regulator_v1_0_13
vlib modelsim_lib/msim/sc_si_converter_v1_0_17
vlib modelsim_lib/msim/sc_node_v1_0_20
vlib modelsim_lib/msim/sc_switchboard_v1_0_10
vlib modelsim_lib/msim/sc_axi2sc_v1_0_12
vlib modelsim_lib/msim/sc_sc2axi_v1_0_12
vlib modelsim_lib/msim/sc_exit_v1_0_20
vlib modelsim_lib/msim/axi_infrastructure_v1_1_0
vlib modelsim_lib/msim/axi_register_slice_v2_1_38

vmap xilinx_vip modelsim_lib/msim/xilinx_vip
vmap axi_infrastructure_v1_2_0 modelsim_lib/msim/axi_infrastructure_v1_2_0
vmap axi_vip_v1_1_24 modelsim_lib/msim/axi_vip_v1_1_24
vmap processing_system7_vip_v1_0_26 modelsim_lib/msim/processing_system7_vip_v1_0_26
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib
vmap axi_lite_ipif_v3_1_0 modelsim_lib/msim/axi_lite_ipif_v3_1_0
vmap interrupt_control_v3_2_0 modelsim_lib/msim/interrupt_control_v3_2_0
vmap axi_gpio_v2_0_38 modelsim_lib/msim/axi_gpio_v2_0_38
vmap sc_util_v1_1_0 modelsim_lib/msim/sc_util_v1_1_0
vmap proc_sys_reset_v5_0_18 modelsim_lib/msim/proc_sys_reset_v5_0_18
vmap sc_ultralite_v1_0_2 modelsim_lib/msim/sc_ultralite_v1_0_2
vmap sc_mmu_v1_0_17 modelsim_lib/msim/sc_mmu_v1_0_17
vmap sc_transaction_regulator_v1_0_13 modelsim_lib/msim/sc_transaction_regulator_v1_0_13
vmap sc_si_converter_v1_0_17 modelsim_lib/msim/sc_si_converter_v1_0_17
vmap sc_node_v1_0_20 modelsim_lib/msim/sc_node_v1_0_20
vmap sc_switchboard_v1_0_10 modelsim_lib/msim/sc_switchboard_v1_0_10
vmap sc_axi2sc_v1_0_12 modelsim_lib/msim/sc_axi2sc_v1_0_12
vmap sc_sc2axi_v1_0_12 modelsim_lib/msim/sc_sc2axi_v1_0_12
vmap sc_exit_v1_0_20 modelsim_lib/msim/sc_exit_v1_0_20
vmap axi_infrastructure_v1_1_0 modelsim_lib/msim/axi_infrastructure_v1_1_0
vmap axi_register_slice_v2_1_38 modelsim_lib/msim/axi_register_slice_v2_1_38

vlog -work xilinx_vip  -incr -mfcu  -sv -L sc_util_v1_1_0 -L sc_ultralite_v1_0_2 -L axi_vip_v1_1_24 -L processing_system7_vip_v1_0_26 -L sc_exit_v1_0_20 -L sc_sc2axi_v1_0_12 -L sc_axi2sc_v1_0_12 -L sc_switchboard_v1_0_10 -L sc_node_v1_0_20 -L sc_si_converter_v1_0_17 -L sc_transaction_regulator_v1_0_13 -L sc_mmu_v1_0_17 -L xilinx_vip "+incdir+C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/include" \
"C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/hdl/axi_vip_if.sv" \
"C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/hdl/clk_vip_if.sv" \
"C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work axi_infrastructure_v1_2_0  -incr -mfcu  "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/c730/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ac2f/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/aa83/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/20f0/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ec67/hdl" "+incdir+../../../../../../../AMDDesignTools/2026.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/include" \
"../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/c730/hdl/axi_infrastructure_v1_2_rfs.v" \

vlog -work axi_vip_v1_1_24  -incr -mfcu  -sv -L sc_util_v1_1_0 -L sc_ultralite_v1_0_2 -L axi_vip_v1_1_24 -L processing_system7_vip_v1_0_26 -L sc_exit_v1_0_20 -L sc_sc2axi_v1_0_12 -L sc_axi2sc_v1_0_12 -L sc_switchboard_v1_0_10 -L sc_node_v1_0_20 -L sc_si_converter_v1_0_17 -L sc_transaction_regulator_v1_0_13 -L sc_mmu_v1_0_17 -L xilinx_vip "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/c730/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ac2f/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/aa83/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/20f0/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ec67/hdl" "+incdir+../../../../../../../AMDDesignTools/2026.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/include" \
"../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/b82d/hdl/axi_vip_v1_1_sim_rfs.sv" \

vlog -work processing_system7_vip_v1_0_26  -incr -mfcu  -sv -L sc_util_v1_1_0 -L sc_ultralite_v1_0_2 -L axi_vip_v1_1_24 -L processing_system7_vip_v1_0_26 -L sc_exit_v1_0_20 -L sc_sc2axi_v1_0_12 -L sc_axi2sc_v1_0_12 -L sc_switchboard_v1_0_10 -L sc_node_v1_0_20 -L sc_si_converter_v1_0_17 -L sc_transaction_regulator_v1_0_13 -L sc_mmu_v1_0_17 -L xilinx_vip "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/c730/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ac2f/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/aa83/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/20f0/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ec67/hdl" "+incdir+../../../../../../../AMDDesignTools/2026.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/include" \
"../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ac2f/hdl/processing_system7_vip_v1_0_sim_rfs.sv" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/c730/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ac2f/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/aa83/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/20f0/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ec67/hdl" "+incdir+../../../../../../../AMDDesignTools/2026.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/include" \
"../../../bd/astra_sense_system/ip/astra_sense_system_processing_system7_0_0/sim/astra_sense_system_processing_system7_0_0.v" \

vcom -work axi_lite_ipif_v3_1_0  -93  \
"../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/de33/hdl/axi_lite_ipif_v3_1_rfs.vhd" \

vcom -work interrupt_control_v3_2_0  -93  \
"../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/e2ca/hdl/interrupt_control_v3_2_rfs.vhd" \

vcom -work axi_gpio_v2_0_38  -93  \
"../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/6ccd/hdl/axi_gpio_v2_0_rfs.vhd" \

vcom -work xil_defaultlib  -93  \
"../../../bd/astra_sense_system/ip/astra_sense_system_axi_gpio_0_0/sim/astra_sense_system_axi_gpio_0_0.vhd" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/c730/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ac2f/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/aa83/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/20f0/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ec67/hdl" "+incdir+../../../../../../../AMDDesignTools/2026.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/include" \
"../../../bd/astra_sense_system/ip/astra_sense_system_axi_smc_0/bd_0/sim/rtl/bd_cf3d.v" \

vlog -work sc_util_v1_1_0  -incr -mfcu  -sv -L sc_util_v1_1_0 -L sc_ultralite_v1_0_2 -L axi_vip_v1_1_24 -L processing_system7_vip_v1_0_26 -L sc_exit_v1_0_20 -L sc_sc2axi_v1_0_12 -L sc_axi2sc_v1_0_12 -L sc_switchboard_v1_0_10 -L sc_node_v1_0_20 -L sc_si_converter_v1_0_17 -L sc_transaction_regulator_v1_0_13 -L sc_mmu_v1_0_17 -L xilinx_vip "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/c730/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ac2f/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/aa83/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/20f0/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ec67/hdl" "+incdir+../../../../../../../AMDDesignTools/2026.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/include" \
"../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/aa83/hdl/sc_util_v1_1_rfs.sv" \

vcom -work proc_sys_reset_v5_0_18  -93  \
"../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/21cf/hdl/proc_sys_reset_v5_0_rfs.vhd" \

vcom -work sc_ultralite_v1_0_2  -93  \
"../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/6924/hdl/sc_ultralite_v1_0_vh_rfs.vhd" \

vlog -work sc_ultralite_v1_0_2  -incr -mfcu  -sv -L sc_util_v1_1_0 -L sc_ultralite_v1_0_2 -L axi_vip_v1_1_24 -L processing_system7_vip_v1_0_26 -L sc_exit_v1_0_20 -L sc_sc2axi_v1_0_12 -L sc_axi2sc_v1_0_12 -L sc_switchboard_v1_0_10 -L sc_node_v1_0_20 -L sc_si_converter_v1_0_17 -L sc_transaction_regulator_v1_0_13 -L sc_mmu_v1_0_17 -L xilinx_vip "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/c730/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ac2f/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/aa83/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/20f0/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ec67/hdl" "+incdir+../../../../../../../AMDDesignTools/2026.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/include" \
"../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/6924/hdl/sc_ultralite_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -mfcu  -sv -L sc_util_v1_1_0 -L sc_ultralite_v1_0_2 -L axi_vip_v1_1_24 -L processing_system7_vip_v1_0_26 -L sc_exit_v1_0_20 -L sc_sc2axi_v1_0_12 -L sc_axi2sc_v1_0_12 -L sc_switchboard_v1_0_10 -L sc_node_v1_0_20 -L sc_si_converter_v1_0_17 -L sc_transaction_regulator_v1_0_13 -L sc_mmu_v1_0_17 -L xilinx_vip "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/c730/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ac2f/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/aa83/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/20f0/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ec67/hdl" "+incdir+../../../../../../../AMDDesignTools/2026.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/include" \
"../../../bd/astra_sense_system/ip/astra_sense_system_axi_smc_0/bd_0/ip/ip_0/sim/bd_cf3d_sc_ul_0.sv" \

vlog -work sc_mmu_v1_0_17  -incr -mfcu  -sv -L sc_util_v1_1_0 -L sc_ultralite_v1_0_2 -L axi_vip_v1_1_24 -L processing_system7_vip_v1_0_26 -L sc_exit_v1_0_20 -L sc_sc2axi_v1_0_12 -L sc_axi2sc_v1_0_12 -L sc_switchboard_v1_0_10 -L sc_node_v1_0_20 -L sc_si_converter_v1_0_17 -L sc_transaction_regulator_v1_0_13 -L sc_mmu_v1_0_17 -L xilinx_vip "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/c730/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ac2f/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/aa83/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/20f0/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ec67/hdl" "+incdir+../../../../../../../AMDDesignTools/2026.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/include" \
"../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/d422/hdl/sc_mmu_v1_0_rfs.sv" \

vlog -work sc_transaction_regulator_v1_0_13  -incr -mfcu  -sv -L sc_util_v1_1_0 -L sc_ultralite_v1_0_2 -L axi_vip_v1_1_24 -L processing_system7_vip_v1_0_26 -L sc_exit_v1_0_20 -L sc_sc2axi_v1_0_12 -L sc_axi2sc_v1_0_12 -L sc_switchboard_v1_0_10 -L sc_node_v1_0_20 -L sc_si_converter_v1_0_17 -L sc_transaction_regulator_v1_0_13 -L sc_mmu_v1_0_17 -L xilinx_vip "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/c730/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ac2f/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/aa83/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/20f0/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ec67/hdl" "+incdir+../../../../../../../AMDDesignTools/2026.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/include" \
"../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/f929/hdl/sc_transaction_regulator_v1_0_rfs.sv" \

vlog -work sc_si_converter_v1_0_17  -incr -mfcu  -sv -L sc_util_v1_1_0 -L sc_ultralite_v1_0_2 -L axi_vip_v1_1_24 -L processing_system7_vip_v1_0_26 -L sc_exit_v1_0_20 -L sc_sc2axi_v1_0_12 -L sc_axi2sc_v1_0_12 -L sc_switchboard_v1_0_10 -L sc_node_v1_0_20 -L sc_si_converter_v1_0_17 -L sc_transaction_regulator_v1_0_13 -L sc_mmu_v1_0_17 -L xilinx_vip "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/c730/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ac2f/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/aa83/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/20f0/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ec67/hdl" "+incdir+../../../../../../../AMDDesignTools/2026.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/include" \
"../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/bb4f/hdl/sc_si_converter_v1_0_rfs.sv" \

vlog -work sc_node_v1_0_20  -incr -mfcu  -sv -L sc_util_v1_1_0 -L sc_ultralite_v1_0_2 -L axi_vip_v1_1_24 -L processing_system7_vip_v1_0_26 -L sc_exit_v1_0_20 -L sc_sc2axi_v1_0_12 -L sc_axi2sc_v1_0_12 -L sc_switchboard_v1_0_10 -L sc_node_v1_0_20 -L sc_si_converter_v1_0_17 -L sc_transaction_regulator_v1_0_13 -L sc_mmu_v1_0_17 -L xilinx_vip "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/c730/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ac2f/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/aa83/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/20f0/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ec67/hdl" "+incdir+../../../../../../../AMDDesignTools/2026.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/include" \
"../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/20f0/hdl/sc_node_v1_0_rfs.sv" \

vlog -work sc_switchboard_v1_0_10  -incr -mfcu  -sv -L sc_util_v1_1_0 -L sc_ultralite_v1_0_2 -L axi_vip_v1_1_24 -L processing_system7_vip_v1_0_26 -L sc_exit_v1_0_20 -L sc_sc2axi_v1_0_12 -L sc_axi2sc_v1_0_12 -L sc_switchboard_v1_0_10 -L sc_node_v1_0_20 -L sc_si_converter_v1_0_17 -L sc_transaction_regulator_v1_0_13 -L sc_mmu_v1_0_17 -L xilinx_vip "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/c730/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ac2f/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/aa83/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/20f0/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ec67/hdl" "+incdir+../../../../../../../AMDDesignTools/2026.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/include" \
"../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/b9f3/hdl/sc_switchboard_v1_0_rfs.sv" \

vlog -work sc_axi2sc_v1_0_12  -incr -mfcu  -sv -L sc_util_v1_1_0 -L sc_ultralite_v1_0_2 -L axi_vip_v1_1_24 -L processing_system7_vip_v1_0_26 -L sc_exit_v1_0_20 -L sc_sc2axi_v1_0_12 -L sc_axi2sc_v1_0_12 -L sc_switchboard_v1_0_10 -L sc_node_v1_0_20 -L sc_si_converter_v1_0_17 -L sc_transaction_regulator_v1_0_13 -L sc_mmu_v1_0_17 -L xilinx_vip "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/c730/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ac2f/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/aa83/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/20f0/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ec67/hdl" "+incdir+../../../../../../../AMDDesignTools/2026.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/include" \
"../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/b3d1/hdl/sc_axi2sc_v1_0_rfs.sv" \

vlog -work sc_sc2axi_v1_0_12  -incr -mfcu  -sv -L sc_util_v1_1_0 -L sc_ultralite_v1_0_2 -L axi_vip_v1_1_24 -L processing_system7_vip_v1_0_26 -L sc_exit_v1_0_20 -L sc_sc2axi_v1_0_12 -L sc_axi2sc_v1_0_12 -L sc_switchboard_v1_0_10 -L sc_node_v1_0_20 -L sc_si_converter_v1_0_17 -L sc_transaction_regulator_v1_0_13 -L sc_mmu_v1_0_17 -L xilinx_vip "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/c730/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ac2f/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/aa83/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/20f0/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ec67/hdl" "+incdir+../../../../../../../AMDDesignTools/2026.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/include" \
"../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/8853/hdl/sc_sc2axi_v1_0_rfs.sv" \

vlog -work sc_exit_v1_0_20  -incr -mfcu  -sv -L sc_util_v1_1_0 -L sc_ultralite_v1_0_2 -L axi_vip_v1_1_24 -L processing_system7_vip_v1_0_26 -L sc_exit_v1_0_20 -L sc_sc2axi_v1_0_12 -L sc_axi2sc_v1_0_12 -L sc_switchboard_v1_0_10 -L sc_node_v1_0_20 -L sc_si_converter_v1_0_17 -L sc_transaction_regulator_v1_0_13 -L sc_mmu_v1_0_17 -L xilinx_vip "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/c730/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ac2f/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/aa83/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/20f0/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ec67/hdl" "+incdir+../../../../../../../AMDDesignTools/2026.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/include" \
"../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/b0c6/hdl/sc_exit_v1_0_rfs.sv" \

vlog -work axi_infrastructure_v1_1_0  -incr -mfcu  "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/c730/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ac2f/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/aa83/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/20f0/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ec67/hdl" "+incdir+../../../../../../../AMDDesignTools/2026.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/include" \
"../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \

vlog -work axi_register_slice_v2_1_38  -incr -mfcu  "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/c730/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ac2f/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/aa83/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/20f0/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ec67/hdl" "+incdir+../../../../../../../AMDDesignTools/2026.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/include" \
"../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/0f5b/hdl/axi_register_slice_v2_1_rfs.v" \

vlog -work xil_defaultlib  -incr -mfcu  -sv -L sc_util_v1_1_0 -L sc_ultralite_v1_0_2 -L axi_vip_v1_1_24 -L processing_system7_vip_v1_0_26 -L sc_exit_v1_0_20 -L sc_sc2axi_v1_0_12 -L sc_axi2sc_v1_0_12 -L sc_switchboard_v1_0_10 -L sc_node_v1_0_20 -L sc_si_converter_v1_0_17 -L sc_transaction_regulator_v1_0_13 -L sc_mmu_v1_0_17 -L xilinx_vip "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/c730/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ac2f/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/aa83/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/20f0/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ec67/hdl" "+incdir+../../../../../../../AMDDesignTools/2026.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/include" \
"../../../bd/astra_sense_system/ip/astra_sense_system_axi_smc_0/sim/astra_sense_system_axi_smc_0.sv" \

vcom -work xil_defaultlib  -93  \
"../../../bd/astra_sense_system/ip/astra_sense_system_rst_ps7_0_50M_0/sim/astra_sense_system_rst_ps7_0_50M_0.vhd" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/c730/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ac2f/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/aa83/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/20f0/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ec67/hdl" "+incdir+../../../../../../../AMDDesignTools/2026.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/include" \
"../../../bd/astra_sense_system/sim/rtl/astra_sense_system.v" \

vlog -work xil_defaultlib  -incr -mfcu  -sv -L sc_util_v1_1_0 -L sc_ultralite_v1_0_2 -L axi_vip_v1_1_24 -L processing_system7_vip_v1_0_26 -L sc_exit_v1_0_20 -L sc_sc2axi_v1_0_12 -L sc_axi2sc_v1_0_12 -L sc_switchboard_v1_0_10 -L sc_node_v1_0_20 -L sc_si_converter_v1_0_17 -L sc_transaction_regulator_v1_0_13 -L sc_mmu_v1_0_17 -L xilinx_vip "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/c730/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ac2f/hdl" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/aa83/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/20f0/hdl/verilog" "+incdir+../../../../ASTRA_SENSE_X_FPGA.gen/sources_1/bd/astra_sense_system/ipshared/ec67/hdl" "+incdir+../../../../../../../AMDDesignTools/2026.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.2/Vivado/data/xilinx_vip/include" \
"../../../bd/astra_sense_system/ip/astra_sense_system_parallel_sensor_proc_0_0/sim/astra_sense_system_parallel_sensor_proc_0_0.sv" \

vlog -work xil_defaultlib \
"glbl.v"

