# The real fix: synthesise again for the faster clock
cd $PROJ_ROOT/dc
./scripts/run_dc.sh alu8 3
cd ../pt
./scripts/run_pt.sh alu8 3

# IMPORTANT: restore the 10 ns netlist for the next labs
cd ../dc
./scripts/run_dc.sh alu8 10
cd ../formality
./scripts/run_fm.sh alu8
cd ../pt
./scripts/run_pt.sh alu8
