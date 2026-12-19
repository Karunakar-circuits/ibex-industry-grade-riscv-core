# Ibex – Industry-Grade RISC-V Core Study & Verification Project

This package is a **study and reproducible verification workspace** for the open-source
lowRISC Ibex CPU. It is not a reimplementation of Ibex and does not contain a copied
snapshot of the upstream RTL. The setup script fetches the official source repository
when run on a machine with Git/network access.

## What is included
- A guided architecture and microarchitecture study plan.
- A pinned-by-user upstream checkout workflow (`scripts/get_ibex.sh`).
- RTL quality, lint, simulation, formal, and regression checklists.
- A small SystemVerilog assertion example and a reusable testbench skeleton.
- Verification plan, coverage plan, bug-report template, and review questions.
- Commands for common Ibex/FuseSoC workflows.
- Expected deliverables and evidence checklist for a project review.

## Quick start (Linux / WSL)
1. Install Git, Python 3, a supported SystemVerilog simulator (Verilator recommended),
   and the tools required by the current upstream Ibex documentation.
2. Run:
   ```bash
   chmod +x scripts/*.sh
   ./scripts/get_ibex.sh
   ```
3. Read `upstream/README.md` and the upstream documentation. Follow the tool versions
   and commands documented by the checked-out Ibex revision.
4. Use `scripts/run_upstream_checks.sh` as a starting point; it invokes upstream
   FuseSoC targets only after the checkout exists.
5. Record tool versions, commands, logs, and test results in `results/`.

## Important scope note
“Production-quality” describes the upstream Ibex project and its engineering process.
This ZIP is a learning/verification companion. Do not present the included skeleton
testbench or assertion example as complete verification of Ibex. A successful build
must be demonstrated against the actual upstream source and toolchain.

## Project tree
```text
Ibex_Industry_Grade_RISCV_Project/
├── README.md
├── rtl/                 # Small reusable assertion example; upstream RTL fetched separately
├── tb/                  # Testbench starter and verification notes
├── docs/                # Architecture, RTL standards, verification and review material
├── scripts/             # Fetch and run-check helper scripts
├── results/             # Templates for measured results
└── waves/               # Waveform capture instructions
```

## Official upstream project
https://github.com/lowRISC/ibex
