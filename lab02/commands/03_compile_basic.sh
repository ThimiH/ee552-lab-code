cd $PROJ_ROOT/vcs
mkdir -p reports/alu8

vcs -full64 -sverilog -timescale=1ns/1ps \
    -debug_access+all \
    -f scripts/alu8.f -top alu8_tb \
    -o alu8_simv \
    -l reports/alu8/compile.log
