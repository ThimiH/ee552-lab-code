vcs -full64 -sverilog -timescale=1ns/1ps \
    -debug_access+all -kdb \
    +define+FSDB \
    -f scripts/alu8.f -top alu8_tb \
    -o alu8_simv \
    -l reports/alu8/compile.log

./alu8_simv -l reports/alu8/sim.log
ls -lh alu8.fsdb
