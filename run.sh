#!/bin/bash
set -e
export PATH=$HOME/riscv/bin:$PATH
NAME=${1:-test_add}
OUT=data/$NAME
mkdir -p $OUT

riscv64-unknown-elf-gcc -march=rv32i -mabi=ilp32 -nostdlib -Ttext=0x80000000 -Wl,-N -o $NAME.elf $NAME.s
riscv64-unknown-elf-objcopy -O binary -j .text $NAME.elf $NAME.bin
spike --isa=rv32i -l --log-commits --log=$NAME.log --instructions=1000 $NAME.elf

python3 scripts/split.py $NAME.log $OUT
od -An -tx4 -w4 -v $NAME.bin | tr -d ' ' > $OUT/input.txt

wc -l $OUT/*.txt