onbreak {quit -f}
onerror {quit -f}

vsim -voptargs="+acc"  -L xil_defaultlib -L xilinx_vip -L axi_infrastructure_v1_2_0 -L axi_vip_v1_1_24 -L processing_system7_vip_v1_0_26 -L axi_lite_ipif_v3_1_0 -L interrupt_control_v3_2_0 -L axi_gpio_v2_0_38 -L sc_util_v1_1_0 -L proc_sys_reset_v5_0_18 -L sc_ultralite_v1_0_2 -L sc_mmu_v1_0_17 -L sc_transaction_regulator_v1_0_13 -L sc_si_converter_v1_0_17 -L sc_node_v1_0_20 -L sc_switchboard_v1_0_10 -L sc_axi2sc_v1_0_12 -L sc_sc2axi_v1_0_12 -L sc_exit_v1_0_20 -L axi_infrastructure_v1_1_0 -L axi_register_slice_v2_1_38 -L xilinx_vip -L unisims_ver -L unimacro_ver -L secureip -lib xil_defaultlib xil_defaultlib.astra_sense_system xil_defaultlib.glbl

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure
view signals

do {astra_sense_system.udo}

run 1000ns

quit -force
