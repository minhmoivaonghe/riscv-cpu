# Bug Log — Multi-Cycle RISC-V Core Verification

This document records bugs found during design and verification, including symptoms, root cause analysis, and fixes.

---

## Bug #1 — Testbench checked the wrong signal (`alu_result`)

| Field | Detail |
|---|---|
| **Component** | Testbench |
| **Affected instructions** | B-type, J-type (`jal`, `jalr`), Load |
| **Severity** | High: false failures in simulation |
| **Status** | Fixed |

### Symptom
After adding branch, jump, and load instructions, simulation reported mismatches against the reference model, even though the core behaved correctly.

### Root cause
The testbench compared the reference model's expected value against `alu_result`, exported directly from the design. However, `alu_result` only carries the ALU output. For jumps, the value written back is `PC + 4`; for loads, it is the data read from memory. The bug was in the testbench, not the design.

### Fix
Added a write-back mux in the design and compared the reference model against the actual write-back value (`wb_data`) instead of `alu_result`:

```verilog
wire [31:0] wb_data = (is_jal || is_jalr) ? (pc + 4)  :
                      (is_load)           ? load_out :
                                            alu_result;
```

### Lesson
Check the architectural result (what is written to the register file), not an internal datapath signal.

---

## Bug #2 — Store (S-type) wrote to the wrong memory address

| Field | Detail |
|---|---|
| **Component** | Control FSM / memory write enable |
| **Affected instructions** | S-type (stores) |
| **Severity** | High: memory corruption |
| **Status** | Fixed |

### Symptom
S-type instructions failed in simulation. Waveform inspection showed the RAM writing to an incorrect address.

### Root cause
- The memory write enable was a combinational wire: `we = (state == EXECUTE)`.
- `alu_op` was decoded from `funct3`/`funct7` inside the `EXECUTE` state using non-blocking assignments.

On the clock edge leaving `DECODE`, `state` updates to `EXECUTE`, so `we` goes high immediately. At that moment, `alu_op` still holds the value from the previous instruction, since its non-blocking update only takes effect on the next edge. The ALU therefore computed the store address with a stale operation. If the previous instruction was not an ADD, the address was wrong.

### Fix
1. Changed `mem_we` to a registered signal (non-blocking assignment).
2. Moved `alu_op` decoding to combinational logic (blocking assignments), so it is valid as soon as its inputs are.
3. Added a dedicated `SMEM` state for stores that asserts `mem_we` for exactly one cycle. Other instructions go through `EXECUTE` as usual. The separate state also makes future debugging clearer.

```verilog
SMEM: begin
    mem_we <= 1'b1;
    state  <= WRITE;
end
WRITE: begin
    mem_we <= 1'b0;
end
```

### Lesson
Avoid driving a write enable combinationally from FSM state when the data or address it depends on is registered in that same state. Make sure control and data are aligned to the same clock cycle.

---

## Bug #3 — `addi` decoded as `sub` when `funct7[5] = 1`

| Field | Detail |
|---|---|
| **Component** | Design (ALU control decode) |
| **Affected instructions** | I-type arithmetic (`addi`) |
| **Severity** | High: wrong results for valid instructions |
| **Status** | Fixed |

### Symptom
After extending the core from R-type to I-type, `addi x1, x2, 1024` produced a wrong result. It behaved like a subtraction instead of an addition.

### Root cause
`alu_op` was decoded from `funct3` and `funct7[5]` only, which is correct for R-type but not for I-type:

```verilog
wire [3:0] alu_op = (funct3 == 3'b000) ? (funct7[5] ? ALU_SUB : ALU_ADD) : ...
```

I-type has no `sub`, and for I-type instructions the `funct7` field is just the upper bits of the immediate. The immediate `1024` (`0x400`) sets bit 30 of the instruction, which is the same bit as `funct7[5]`. The decoder therefore saw `funct7[5] = 1` and selected `ALU_SUB` for `addi`.

### Fix
Only treat `funct7[5]` as a SUB selector for R-type instructions, using an `is_rtype` flag:

```verilog
wire [3:0] alu_op = (funct3 == 3'b000) ? ((is_rtype && funct7[5]) ? ALU_SUB : ALU_ADD) : ...
```

### Lesson
When reusing decode logic for a new instruction format, check which instruction fields are still opcode bits and which have become immediate bits. Note that `funct7[5]` also matters for `srai`/`srli`, so the `is_rtype` condition will need revisiting when shift-immediate is added.

---

## Bug #4 — Testbench answer index (`j`) drifted on `rd = x0` instructions

| Field | Detail |
|---|---|
| **Component** | Testbench |
| **Affected instructions** | Any instruction with `rd = x0` (e.g. `add x0, x13, x23` = `01768033`) |
| **Severity** | Medium: false WB failures from the offending instruction onward |
| **Status** | Fixed |

### Symptom
After a certain instruction, every following WB comparison failed even though the core's results were correct.

### Root cause
Spike leaves the answer blank for instructions that do not write a register (`rd = x0`), so `answers.txt` has no entry for them. The testbench still incremented `j` (the index into `answers.txt`) for these instructions, so `j` ran ahead of the real answers and every later comparison used the wrong expected value. The bug was in the testbench, not the design.

### Fix
Only advance `j` when the instruction actually writes a register:

```verilog
if (!dut.is_branch && !dut.is_stype && dut.rd != 0) j = j + 1;
```

### Lesson
When the comparison data drifts, first check that the testbench counts exactly the instructions that have a reference answer, before suspecting the DUT.

## BUG-005: Address offset mismatch between Spike and core (0x8000xxxx vs 0x0000xxxx)

- **Symptom:** Instructions that write an address-derived value to a register (`jal`, `auipc`, and `addi` chains built on them) produce `0x8000xxxx` in `answers.txt`, while the core produces `0x0000xxxx` (e.g. x31 = `0x8000080F` vs `0x0000080F`). PCs in `exp_pc.txt` match because the base is already subtracted.
- **Root cause:** Spike loads the program at `0x80000000`, while the core resets PC to `0x0`. The core is correct; only the base address differs.
- **Tried, did not work:** `-m0x0:0x10000 --pc=0x0` fails with `devices at [0, 1000) and [0, 10000) overlap`, because it collides with Spike's boot ROM at `0x1000`.
- **Fix:** In `split.py`, subtract `BASE` (`0x80000000`) from any register write value in `[BASE, BASE + 1 MiB)`.
- **Limitation:** A test that deliberately produces data of the form `0x8000xxxx` (e.g. `lui` loading `0x80000000`) will be wrongly adjusted.
- **Cleaner alternative (not done yet):** Reset the core PC to `0x80000000` and remove the subtraction entirely.
- **Status:** Resolved (workaround).
