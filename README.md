# RISC-V CPU (RV32I, Multi-Cycle)

![ci](https://github.com/minhmoivaonghe/riscv-cpu/actions/workflows/ci.yml/badge.svg)

A multi-cycle RV32I CPU written in SystemVerilog, built as a learning project in digital design and verification. Every test is checked automatically against [Spike](https://github.com/riscv-software-src/riscv-isa-sim), the official RISC-V ISA simulator, used as the golden reference model.

## Highlights

- Implements the RV32I base ISA (all instructions except FENCE/ECALL/EBREAK)
- Self-checking testbench: compares the PC and write-back value of every executed instruction against Spike's commit log
- Fully scripted flow: assembly -> 32-bit machine code -> Spike reference -> test vectors -> simulation
- CI on every push (GitHub Actions): simulation with Icarus Verilog, coverage with Verilator
- Bug log with root-cause analysis: [bugs.md](bugs.md)

## Supported Instructions

| Type | Instructions |
|---|---|
| R-type | `ADD SUB AND OR XOR SLL SRL SRA SLT SLTU` |
| I-type | `ADDI ANDI ORI XORI SLLI SRLI SRAI SLTI SLTIU` |
| Load / Store | `LB LH LW LBU LHU` / `SB SH SW` |
| Branch | `BEQ BNE BLT BGE BLTU BGEU` |
| Jump / Upper | `JAL JALR` / `LUI AUIPC` |

## Design

FSM: `DECODE -> (EXECUTE for loads | SMEM for stores) -> WRITE`

Most instructions take 2 cycles; loads and stores take 3.

| Module | Role |
|---|---|
| `hehe` | Top level: FSM, register file, PC |
| `decoder` / `immcheck` | Instruction field and immediate decoding |
| `alu` | Arithmetic, logic, shift, and compare |
| `ittm` / `ram_mem` | Instruction ROM (64 KB) / data RAM (1 KB, byte/half/word) |

## Repository Layout

```
rtl/                design.sv                 CPU
tb/                 checkpc.sv                self-checking testbench
tests/              test_*.s                  assembly test programs
scripts/            split.py                  Spike log -> expected PC / write-back files
run.sh                                        assemble -> Spike -> test vectors
Makefile                                      make sim (Icarus), make cov (Verilator)
.github/workflows/  ci.yml                    simulation + coverage on every push
data/<test>/        input.txt                 32-bit machine code, one word per line (CPU instruction memory)
                    answers.txt               expected write-back value per instruction (from Spike)
                    exp_pc.txt                expected PC per instruction (from Spike)
                    <test>.log                raw Spike commit log
results/                                      simulation logs and coverage reports (CI artifacts)
```

## Verification with Spike

Spike is the golden model. The CPU is never compared against hand-computed values: expected results always come from running the same binary on Spike.

### Pipeline

```
test_add.s --gcc--> test_add.elf --objcopy--> test_add.bin --od--> input.txt  (CPU instruction memory)
                         |
                       Spike (--log-commits) --> test_add.log --split.py--> exp_pc.txt + answers.txt
```

`run.sh` performs every step:

1. **Assemble and link** (RISC-V GNU toolchain):
   ```bash
   riscv64-unknown-elf-gcc -march=rv32i -mabi=ilp32 -nostdlib -Ttext=0x80000000 -Wl,-N -o test_add.elf test_add.s
   ```
2. **Translate to 32-bit machine code.** `objcopy` extracts the raw `.text` section, then `od` writes one 32-bit hex word per line, which is the exact format `$readmemh` loads into the CPU's instruction memory:
   ```bash
   riscv64-unknown-elf-objcopy -O binary -j .text test_add.elf test_add.bin
   od -An -tx4 -w4 -v test_add.bin | tr -d ' ' > data/test_add/input.txt
   ```
   Example: `jal x31, 4` becomes `00400fef`.
3. **Run Spike** with a commit log. For every retired instruction the log records the PC, the encoding, the destination register and its new value, and any memory access:
   ```bash
   spike --isa=rv32i --log-commits --log=test_add.log --instructions=N test_add.elf
   ```
   Example log line: `core   0: 3 0x8000000c (0x00400fef) x31 0x80000010`
4. **Convert the log into test vectors** with `scripts/split.py`:
   - `exp_pc.txt`: PC of each instruction (Spike boot ROM lines are dropped, base `0x80000000` subtracted).
   - `answers.txt`: value written to the destination register. Instructions that write no register (stores, branches, `rd = x0`) leave a blank line, which `$readmemh` skips.
   - Stops at `jal x0, 0` (`0x0000006F`), the end-of-program loop.

### What the testbench checks

At the WRITE state of every instruction, `tb/checkpc.sv` compares:

- the CPU's PC against `exp_pc.txt`
- the write-back data against `answers.txt` (skipped for branches, stores and `rd = x0`)

It prints `pass` / `fail PC` / `fail WB` per instruction and ends with `test done with N error`. CI treats `0 error` as PASS.

### Address base (0x80000000 vs 0x0)

Spike loads programs at `0x80000000`; this CPU resets PC to `0x0`. `split.py` subtracts the base from PCs and from register values that are addresses (`jal`, `auipc` and arithmetic built on them), so both sides match. Limitation: a test that deliberately produces data of the form `0x8000xxxx` would be adjusted wrongly. Details in BUG-005 in [bugs.md](bugs.md).

### Reproducibility

The generated vectors and Spike logs are committed under `data/<test>/`, so simulation does not require Spike or the RISC-V toolchain. Only regenerating vectors does (`bash run.sh`).

## Simulation System (GitHub Actions)

`.github/workflows/ci.yml` runs on every push on a clean Ubuntu runner, with no local setup:

1. Install Icarus Verilog and Verilator.
2. `make sim`: compile the RTL and testbench with Icarus, run, and fail the job unless the log contains `test done with 0 error`.
3. `make cov`: rebuild with Verilator, run with coverage enabled, and write an annotated coverage report.
4. Upload `results/` as the **coverage** artifact: `sim.log` (per-instruction results) and `cov_annotate/` (per-line execution counts; a count of `0` marks code no test reached).

To view: repository -> **Actions** -> latest run -> **Artifacts**.

## How to Run Locally

```bash
make sim    # Icarus Verilog: run test, prints PASS/FAIL
make cov    # Verilator: run test + line/toggle coverage (Linux/WSL/Codespaces)
bash run.sh # regenerate vectors (needs Spike + RISC-V toolchain)
```

ModelSim:

```tcl
vlib work
vlog rtl/design.sv
vlog tb/checkpc.sv
vsim tb
run -all
```

Run from the repository root so the relative `$readmemh("data/...")` paths resolve.

**Tools:** Icarus Verilog, Verilator, ModelSim, Spike, RISC-V GNU toolchain

## Test Results

All tests pass with 0 errors on the current core, checked against Spike.

| Test | Type | Instructions | Errors |
|---|---|---|---|
| `test_all` | Directed (ALU, shift/compare, LUI/AUIPC, load/store, branch, JAL/JALR) | <N> | 0 |
| Random R-type / I-type | Random | <N> | 0 |
| Random S-type | Random | ~800 | 0 |

## Coverage

Measured with Verilator on the `test_all` run (commit `<hash>`). The program has 2831 static instructions (most of them `nop` padding used to test large branch and jump offsets), and 541 are executed. The simulation runs 1024 instruction slots, and the last 483 spin in the end loop.

| Metric | Result |
|---|---|
| Line | 98.6% (136/138 points); 100% (136/136) excluding 2 unreachable `default` branches |
| Branch | <__>% |
| Toggle | <__>% |

The two uncovered points are defensive `default` branches that no valid RV32I program can reach:

- `alu`: `default: result = 32'b0;`. `alu_op` is only generated as 0..10, so values 11..15 never occur.
- `hehe`: `default: state <= decode;`. `state` is only assigned `decode`, `execute`, `smem` or `write`, so values 4..15 never occur.

They are kept in the RTL for safety and can be excluded from the report with `// verilator coverage_off` / `// verilator coverage_on`. Illegal instructions are not tested: Spike traps on them, so its log would no longer match the CPU.

Line and branch coverage show which RTL statements the tests exercise. Toggle coverage is lower because the high bits of the PC and addresses never change in small programs. Reports are generated by CI on every push (see the `coverage` artifact).

## What I Learned

- Aligning FSM control signals with the data they depend on (BUG-002 in [bugs.md](bugs.md)).
- Checking the architectural result (write-back data) instead of internal signals (BUG-001).
- Building a golden-model flow around Spike: ELF -> machine code -> commit log -> test vectors.
- Using coverage to find untested instructions, and making results reproducible with CI.

## Author

Đỗ Thành Minh ([@minhmoivaonghe](https://github.com/minhmoivaonghe)), B.Eng. Computer Engineering (IC Design), IUH