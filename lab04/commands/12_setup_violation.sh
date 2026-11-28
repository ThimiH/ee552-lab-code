cd $PROJ_ROOT/pt

# What-if: the same 10 ns netlist analysed with a 3 ns clock
./scripts/run_pt.sh alu8 3
less reports/alu8/violations.rpt
less reports/alu8/2_timing_max.rpt
