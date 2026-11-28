# Coverage only inside the DUT (not the testbench)
echo "+tree alu8_tb.dut" > reports/alu8/cov_hier.cfg

# 1. Compile with coverage instrumentation
vcs -full64 -sverilog -timescale=1ns/1ps \
    -debug_access+all -kdb +define+FSDB \
    -cm line+cond+fsm+tgl+branch \
    -cm_dir alu8_cov.vdb -cm_hier reports/alu8/cov_hier.cfg \
    -f scripts/alu8.f -top alu8_tb -o alu8_simv \
    -l reports/alu8/compile.log

# 2. Simulate with coverage collection
./alu8_simv -cm line+cond+fsm+tgl+branch -cm_dir alu8_cov.vdb \
    -l reports/alu8/sim.log

# 3. Generate the report (HTML + text)
urg -dir alu8_cov.vdb -report reports/alu8/coverage -format both
cat reports/alu8/coverage/dashboard.txt
