#!/bin/bash
set -e
mkdir -p data/test_add

riscv64-unknown-elf-gcc -march=rv32i -mabi=ilp32 -nostdlib -Ttext=0x80000000 -Wl,-N -o test_add.elf test_add.s
riscv64-unknown-elf-objcopy -O binary -j .text test_add.elf test_add.bin
spike --isa=rv32i -l --log-commits --log=test_add.log --instructions=1000 test_add.elf

python3 scripts/filter.py test_add.log > test_add_alu.txt
python3 scripts/split.py test_add.log data/test_add
od -An -tx4 -w4 -v test_add.bin | tr -d ' ' > data/test_add/input.txt

wc -l test_add_alu.txt data/test_add/*.txt
head -3 data/test_add/*.txt