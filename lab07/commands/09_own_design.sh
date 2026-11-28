# 1. SAIF of your design (Lab 2 script, SAIF block in your testbench)
cd $PROJ_ROOT/vcs
./scripts/run_vcs.sh <design> compile
./scripts/run_vcs.sh <design> sim
ls -l <design>_rtl.saif

# 2. Post-route STA and power
cd ../power
./scripts/run_signoff.sh <design> saif
./scripts/run_signoff.sh <design> vectorless 0.1
