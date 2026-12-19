# 5. Toolchain and commands

Ibex uses an upstream-managed build and verification flow. Exact commands and target
names can change; treat the checked-out revision's README, documentation, CI files,
and FuseSoC core files as authoritative.

## Common tools
- Git: source control and exact revision tracking.
- FuseSoC: core dependency and build orchestration.
- Verilator: lint and/or simulation, depending on supported target.
- SystemVerilog simulator: use a version supported by upstream.
- Verible: formatting/lint where configured by the project.
- RISC-V GCC/binutils: assemble and link test programs.
- GTKWave: inspect VCD/FST waveforms.
- Formal tool: only for properties and flows supported by the upstream project.

## Initial commands
```bash
git clone https://github.com/lowRISC/ibex.git upstream
cd upstream
git rev-parse HEAD
# Read README.md and docs before selecting a target.
fusesoc core show lowrisc:ibex:ibex_top
```

Use the target names and commands documented by that exact checkout. Save complete
terminal output to `results/` and include the commit hash in every report.

## Reproducibility record
Record OS/distribution, simulator version, FuseSoC version, RISC-V toolchain version,
Ibex commit, build target, parameters, test seed, command line and exit status.
