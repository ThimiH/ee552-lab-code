# Only if vcs/alu8_rtl.saif is missing: re-run the Lab 2 simulation
cd $PROJ_ROOT/vcs
./scripts/run_vcs.sh alu8 compile
./scripts/run_vcs.sh alu8 sim
ls -l alu8_rtl.saif
