vlib work
vlog list.svh
vopt fifo_top +cover=fcbest -o 5wr
vsim -coverage 5wr +wr_testname=5wr +rd_testname=NONE
coverage save -onexit 5wr.ucdb
add wave -r sim:/fifo_top/wif/*
add wave -r sim:/fifo_top/rif/*
run -all
