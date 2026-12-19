# 1. Ibex architecture study guide

## What Ibex is
Ibex is an open-source, configurable 32-bit RISC-V processor core maintained by
lowRISC. It is intended for integration into larger systems and is accompanied by
engineering infrastructure. Always use the current upstream documentation as the
authoritative source for supported configurations and interfaces.

## Topics to study in order
1. RISC-V execution model: XLEN, privilege levels, instruction formats, CSRs.
2. Pipeline: fetch, decode, execute, write-back behavior and stall/flush conditions.
3. Register file: x0 semantics, read/write ports, reset and implementation options.
4. ALU: arithmetic, logical, compare, shift and branch calculations.
5. Load/store path: alignment, byte enables, sign extension, access faults.
6. Control/status registers: CSR access, counters, exception and interrupt behavior.
7. Branches and jumps: target calculation, redirect, pipeline flush.
8. Debug and trace: debug request, halt/resume, trigger and retirement visibility.
9. Configurability: optional ISA features and parameters; understand the tested configs.
10. Integration: instruction/data interfaces, reset, clock, interrupts and alerts.

## Architecture diagram (conceptual)
```text
         +--------------------+
         | Instruction memory |
         +----------+---------+
                    |
                 Fetch
                    |
             +------v------+
             | Decode /    |
             | control     |
             +------+------+
                    |
             +------v------+
             | Register    |
             | file        |
             +------+------+
                    |
             +------v------+
             | Execute /   |
             | ALU / branch|
             +---+-----+---+
                 |     |
          Data   |     | CSR / exception /
          memory |     | interrupt / debug
                 |     |
             +---v-----v---+
             | Write-back  |
             +-------------+
```
This is a teaching-level block view, not a cycle-accurate or complete Ibex netlist.

## Study outputs
- Draw the actual pipeline from the upstream documentation.
- Trace one ADD, one branch, one load, one store, one CSR instruction.
- Explain what causes stalls, flushes, exceptions, and interrupts.
- List the parameters used in the chosen build and their consequences.
