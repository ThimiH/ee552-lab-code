cd $PROJ_ROOT/pt

# What-if: 10 ns clock, but a large hold margin (pessimistic skew)
./scripts/run_pt.sh alu8 - 0.8
less reports/alu8/2_timing_min.rpt

# Back to the normal constraints
./scripts/run_pt.sh alu8
