cd $PROJ_ROOT/vcs
nano scripts/run_vcs.sh
chmod +x scripts/run_vcs.sh

# Full flow: compile, simulate, coverage report, perf/memory summary
./scripts/run_vcs.sh alu8

# Individual stages
./scripts/run_vcs.sh alu8 wave
SIM_ARGS="+ntests=20 +seed=3" ./scripts/run_vcs.sh alu8 sim
./scripts/run_vcs.sh alu8 cov
