# EE552 VLSI Design - Lab code snippets

Every code box in the EE552 lab sheets links to a file in this repository.
The lab sheets (LaTeX) read the snippets directly from here, so the PDF and
GitHub always show the same code.

```
lab01/
  partA_server/   SSH login, X11, Linux warm-up, file transfer
  partB_github/   Git identity, SSH keys, clone, env.sh, commit/push, tags
  partC_magic/    Magic + ngspice: NAND2 layout, extraction, simulation
lab02/
  rtl/alu8.v      worked-example design (8-bit registered ALU)
  tb/alu8_tb.v    self-checking testbench (FSDB / SAIF dumps)
  scripts/        alu8.f file list, run_vcs.sh (compile/sim/coverage/Verdi)
  commands/       step-by-step commands used in the Lab 2 sheet
lab03/
  constraints/    alu8.sdc (clock, I/O delays, environment, design rules)
  scripts/        alu8_rtl.f, dc_syn.tcl (Design Compiler), run_dc.sh (batch + summary)
  commands/       step-by-step commands used in the Lab 3 sheet
lab04/
  scripts/        fm_verify.tcl + run_fm.sh (Formality), pt_sta.tcl + run_pt.sh (PrimeTime)
  commands/       step-by-step commands used in the Lab 4 sheet
lab05/
  scripts/        ICC2: common.tcl, 00_setup, 01_floorplan, 02_powerplan, 03_place,
                  lab5_flow.tcl, run_lab5.sh
  commands/       step-by-step commands used in the Lab 5 sheet
lab06/
  scripts/        ICC2: 04_cts, 05_route, 06_finish (fillers, checks, DEF/GDS/LEF/SPEF),
                  lab6_flow.tcl, run_lab6.sh
  commands/       step-by-step commands used in the Lab 6 sheet
lab07/
  scripts/        signoff.tcl + run_signoff.sh (post-route PrimeTime + PrimePower),
                  collect_final.sh (final package for Step 8)
  commands/       step-by-step commands used in the Lab 7 sheet
```

Students: copy the snippets into your own project repository (created from
`ee552-project-template`) - do not clone this repository into your project.
