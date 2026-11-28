cd $PROJ_ROOT/power

# Activity from the Lab 2 simulation (SAIF)
./scripts/run_signoff.sh alu8 saif

# Vectorless: the same toggle rate assumed everywhere
./scripts/run_signoff.sh alu8 vectorless 0.05
./scripts/run_signoff.sh alu8 vectorless 0.2
./scripts/run_signoff.sh alu8 vectorless 0.1
