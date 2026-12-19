# 2. RTL engineering standards checklist

Use this checklist when reviewing upstream RTL or writing extensions. Follow the
style and lint rules of the selected Ibex revision rather than inventing local rules.

- Use `logic` for single-bit/vector variables in SystemVerilog; avoid ambiguous types.
- Use `always_ff` for sequential logic and `always_comb` for combinational logic.
- Use nonblocking assignments (`<=`) in sequential processes.
- Give combinational outputs complete assignments; avoid inferred latches.
- Make reset polarity, synchrony, and reset values explicit.
- Size constants and casts deliberately; avoid accidental signed/unsigned mixing.
- Avoid unsized literals in width-sensitive expressions.
- Keep modules cohesive; document non-obvious microarchitectural assumptions.
- Use parameters and packages consistently; avoid hidden configuration dependencies.
- Keep synthesis and simulation behavior aligned; avoid simulation-only constructs in RTL.
- Run lint and treat warnings as review items, not noise.
- Review CDC/RDC and reset-domain assumptions at integration boundaries.
- Check timing-sensitive paths and document intended constraints.
- Use code review, regression tests, and traceable change descriptions.

## Review questions
1. Is every state element reset or intentionally left unreset?
2. Are all state transitions fully specified?
3. Can any arithmetic expression overflow or truncate unexpectedly?
4. Are handshake signals stable under backpressure?
5. Are exceptions and error responses propagated correctly?
6. Are parameters covered by at least one build/test configuration?
