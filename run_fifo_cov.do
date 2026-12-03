vlib work
vlog -sv list.svh
vopt fifo_top +cover=fcbest +acc -o RD_EX_DEPTH
vsim -coverage -assertdebug RD_EX_DEPTH +wr_testname=WR_EX_DEPTH +rd_testname=RD_EX_DEPTH
coverage save -onexit RD_EX_DEPTH.ucdb
add wave -r sim:/fifo_top/wif/*
add wave -r sim:/fifo_top/rif/*
add wave /fifo_top/uut/RESET /fifo_top/uut/NO_WR_FULL /fifo_top/uut/NO_RD_EMPTY /fifo_top/uut/HFULL_NO_HEMPTY /fifo_top/uut/EMPTY_NFULL
atv log -asserts -enable -recursive /fifo_top/uut
run -all
