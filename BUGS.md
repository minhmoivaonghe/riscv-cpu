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

