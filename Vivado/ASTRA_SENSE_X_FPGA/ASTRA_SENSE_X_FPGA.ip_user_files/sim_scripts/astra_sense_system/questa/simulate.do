onbreak {quit -f}
onerror {quit -f}

vsim  -lib xil_defaultlib astra_sense_system_opt

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure
view signals

do {astra_sense_system.udo}

run 1000ns

quit -force
