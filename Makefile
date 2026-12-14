.RECIPEPREFIX = >
RTL = rtl/design.sv
TB  = tb/checkpc.sv

.PHONY: sim cov clean

sim:
> @mkdir -p results
> iverilog -g2012 -s tb -o sim.out $(RTL) $(TB)
> vvp sim.out | tee results/sim.log
> @grep -Eq 'with +0 error' results/sim.log && echo PASS || (echo FAIL; exit 1)

cov:
> @mkdir -p results
> verilator --binary --timing --coverage --top-module tb -Wno-fatal -Mdir obj_dir $(RTL) $(TB)
> ./obj_dir/Vtb | tee results/cov_run.log
> verilator_coverage --annotate results/cov_annotate --annotate-min 1 coverage.dat

clean:
> rm -rf sim.out obj_dir coverage.dat work transcript vsim.wlf
