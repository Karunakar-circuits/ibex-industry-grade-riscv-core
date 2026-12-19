# 6. Viva / interview questions with short answer cues

1. **What is Ibex?** An open-source configurable 32-bit RISC-V CPU core from lowRISC.
2. **What does RV32 mean?** The integer register width and base XLEN are 32 bits.
3. **What is a pipeline?** A way to overlap instruction processing stages.
4. **Why can a pipeline stall?** A dependency or unavailable resource prevents progress.
5. **What is a flush?** Invalidating younger work after a redirect or exceptional event.
6. **What is a CSR?** A control and status register used for privileged/system state.
7. **What is an exception?** A synchronous event caused by the current instruction.
8. **What is an interrupt?** An asynchronous event that can redirect execution.
9. **What is a hazard?** A condition that can make the next instruction unsafe to execute.
10. **Why use assertions?** To check temporal rules and invariants during simulation/formal runs.
11. **What is lint?** Static analysis that catches RTL quality and correctness risks.
12. **What is code coverage?** Which statements/branches/toggles were exercised.
13. **What is functional coverage?** Whether meaningful scenarios and feature combinations occurred.
14. **Why record a Git commit?** To make results reproducible against an exact source revision.
15. **Why test backpressure?** To verify correct behavior when a bus or memory responds late.

For each answer, prepare one example from the actual upstream RTL or test logs.
