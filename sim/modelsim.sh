cd "C:/Users/user/Music/risc v"
vlib work
vlog rtl/design.sv
vlog tb/checkpc.sv
vsim tb
log -r /*
run -all

