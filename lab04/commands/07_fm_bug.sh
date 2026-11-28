cd $PROJ_ROOT/formality

# 1. Break the RTL on purpose (change the SHR line, as in Lab 2)
nano ../rtl/alu8.v

# 2. Compare the broken RTL with the (correct) netlist
./scripts/run_fm.sh alu8
less reports/alu8/failing_points.rpt

# 3. Undo the change and confirm the designs are equivalent again
git checkout -- ../rtl/alu8.v
./scripts/run_fm.sh alu8
