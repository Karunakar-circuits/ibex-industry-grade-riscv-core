# 4. Industry-style development workflow

1. **Baseline:** clone upstream; record commit hash and tool versions.
2. **Understand:** read design docs, supported configurations and contribution rules.
3. **Reproduce:** run an unmodified upstream build and regression first.
4. **Plan:** define a narrowly scoped change, acceptance criteria and risk.
5. **Implement:** follow local RTL style, update documentation and assertions.
6. **Review:** inspect diff, run formatter/linter, request peer review.
7. **Verify:** run targeted tests, full regression, assertions and coverage.
8. **Integrate:** check synthesis/lint implications and system interfaces.
9. **Report:** archive logs, test matrix, commit ID, known limitations and review notes.

## Change review template
- Problem statement:
- Proposed RTL change:
- Affected modules/interfaces:
- Reset/clock impact:
- ISA/configuration impact:
- Assertions added/updated:
- Tests added/updated:
- Lint result:
- Simulation/regression result:
- Coverage impact:
- Synthesis/timing impact:
- Risks and rollback plan:
