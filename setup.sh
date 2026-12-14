#!/bin/bash
cd "$(dirname "$0")"
mkdir -p results .github/workflows

# Makefile
cat > Makefile <<'EOF'
.RECIPEPREFIX = >
RTL = rtl/design.sv
TB  = tb/checkpc.sv

.PHONY: sim cov clean

sim:
> @mkdir -p results
> iverilog -g2012 -s tb -o sim.out $(RTL) $(TB)
> vvp sim.out | tee results/sim.log
> @grep -q "with 0 error" results/sim.log && echo PASS || (echo FAIL; exit 1)

cov:
> @mkdir -p results
> verilator --binary --timing --coverage --top-module tb -Wno-fatal -Mdir obj_dir $(RTL) $(TB)
> ./obj_dir/Vtb | tee results/cov_run.log
> verilator_coverage --annotate results/cov_annotate --annotate-min 1 coverage.dat

clean:
> rm -rf sim.out obj_dir coverage.dat work transcript vsim.wlf
EOF

# GitHub Actions: tự chạy test + coverage mỗi lần push
cat > .github/workflows/ci.yml <<'EOF'
name: ci
on: [push]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: sudo apt-get update && sudo apt-get install -y iverilog verilator make
      - run: make sim
      - run: make cov
      - uses: actions/upload-artifact@v4
        if: always()
        with:
          name: coverage
          path: results/
EOF

printf '*.sh text eol=lf\n*.txt text eol=lf\n*.s text eol=lf\n*.sv text eol=lf\n' > .gitattributes
printf 'work/\nobj_dir/\nsim.out\ncoverage.dat\ntranscript\nvsim.wlf\n*.mpf\n' > .gitignore

# Xóa 2 reg thừa trong testbench (gây lỗi trên Icarus)
sed -i '/reg \[4:0\] hehe;/d; /reg \[31:0\] hihi;/d' tb/checkpc.sv

# Commit và push
git add -A
git commit -m "add Makefile and CI"
git push

echo "Xong. Vào tab Actions trên GitHub để xem kết quả."