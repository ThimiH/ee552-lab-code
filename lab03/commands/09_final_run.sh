cd $PROJ_ROOT/dc

# Final netlist at the specified 10 ns period (used in Labs 4-7)
./scripts/run_dc.sh alu8 10
ls -l ../netlists/
