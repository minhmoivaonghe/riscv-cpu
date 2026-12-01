# RISC-V CPU (RV32I, Multi-Cycle)

A multi-cycle RV32I CPU written in SystemVerilog, built as a learning project in digital design and verification. Every test is checked automatically against a golden model: a custom C++ model for basic R-type, and [Spike](https://github.com/riscv-software-src/riscv-isa-sim) for the rest.

## Highlights

- Implements the RV32I base ISA (all instructions except FENCE/ECALL/EBREAK)
- Self-checking testbenches with PASS/FAIL reports
- Runs real C++ programs compiled to RISC-V machine code
- Bug log with root-cause analysis: [BUGS.md](BUGS.md)

## Supported Instructions

| Type | Instructions |
|---|---|
| R-type | `ADD SUB AND OR XOR SLL SRL SRA SLT SLTU` |
| I-type | `ADDI ANDI ORI XORI SLLI SRLI SRAI SLTI SLTIU` |
| Load / Store | `LB LH LW LBU LHU` / `SB SH SW` |
| Branch | `BEQ BNE BLT BGE BLTU BGEU` |
| Jump / Upper | `JAL JALR` / `LUI AUIPC` |

## Design

FSM: `DECODE → (EXECUTE for loads | SMEM for stores) → WRITE`

Most instructions take 2 cycles; loads and stores take 3.

| Module | Role |
|---|---|
| `hehe` | Top level: FSM, register file, PC |
| `decoder` / `immcheck` | Instruction field and immediate decoding |
| `alu` | Arithmetic, logic, shift, and compare |
| `ittm` / `ram_mem` | Instruction ROM (64 KB) / data RAM (1 KB, byte/half/word) |

## Verification

1. Write a test program (assembly or C++) and compile it to hex.
2. Generate expected results with the C++ model (R-type) or Spike (everything else).
3. Simulate in ModelSim. The testbench compares the CPU's results with the expected values. For C++ programs, it checks the return value in `x10`.

Tests live in `data/`, one folder per category: `rtype`, `load_s_type_test`, `branch_test`, `c++`, `error`.

## How to Run

```bash
g++ model/ittm.cpp -o ittm && ./ittm      # R-type reference results
```

1. Set the test path in `$readmemh` (in `ittm` and `ram_mem`).
2. In ModelSim, `cd` to the project root and run the script in `sim/`.
3. Check PASS/FAIL in the Transcript.

**Tools:** ModelSim, g++, Spike, RISC-V GNU toolchain

## What I Learned

- Aligning FSM control signals with the data they depend on. See Bug #2 in [BUGS.md](BUGS.md).
- Checking the architectural result (write-back data) instead of internal signals. See Bug #1.
- Building a golden-model verification flow, and moving from a custom model to Spike as the ISA grew.

## Author

Đỗ Thành Minh ([@minhmoivaonghe](https://github.com/minhmoivaonghe)), Computer Engineering (IC Design),IUH