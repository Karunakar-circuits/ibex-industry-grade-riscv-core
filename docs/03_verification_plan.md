# 3. Verification plan

## Verification objectives
Demonstrate that the selected upstream Ibex revision builds, passes its supported
regressions, and behaves correctly for the configurations and ISA features claimed
by the project. Do not infer correctness from elaboration alone.

## Verification layers
| Layer | Purpose | Evidence |
|---|---|---|
| Static checks | Syntax, style, width, latch and structural issues | Lint logs |
| Unit tests | ALU, decoder, register file, CSR and load/store blocks | Unit-test logs |
| Core simulation | Instruction execution and architectural behavior | Regression logs |
| ISA tests | RISC-V architectural compliance for enabled extensions | Test reports |
| Assertions | Protocol and microarchitectural invariants | Assertion summary |
| Formal checks | Prove selected properties under explicit assumptions | Tool logs/proof status |
| Coverage | Identify exercised instructions, branches and corner cases | Coverage report |
| Integration | Reset, memory, interrupts, debug and bus interactions | System-level tests |

## Directed test matrix
- Integer arithmetic: ADD, SUB, shifts, comparisons, immediate operations.
- Control flow: conditional branches, JAL, JALR, taken/not-taken cases.
- Memory: LB/LBU/LH/LHU/LW and SB/SH/SW; aligned and supported misaligned cases.
- CSR: read/write/set/clear, legal and illegal access.
- Exceptions: illegal instruction, access fault, breakpoint, environment call.
- Interrupts: enabled/disabled, pending/cleared, priority and return behavior.
- Debug: request, entry, halt, resume and single-step where configured.
- Reset: assertion, release, and reset during idle/busy scenarios as supported.
- Backpressure: delayed instruction/data responses and wait-state stress.
- Configuration: each supported parameter/ISA profile selected for the project.

## Pass/fail rules
- All required tests complete with zero unexpected failures.
- No unexplained lint errors; warnings are dispositioned.
- Assertions have no unexplained failures.
- Coverage goals are defined before execution and gaps are explained.
- Tool versions, source commit, commands, seeds and logs are archived.
