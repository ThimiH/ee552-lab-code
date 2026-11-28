cd $PROJ_ROOT

# 1. Constraints for your design (start from the alu8 file)
cp constraints/alu8.sdc constraints/<design>.sdc
nano constraints/<design>.sdc

# 2. RTL file list for synthesis (no testbench)
nano dc/scripts/<design>_rtl.f

# 3. Synthesise and look for latches and other warnings
cd dc
./scripts/run_dc.sh <design>
grep -i "latch" reports/<design>/dc.log
less reports/<design>/check_design_post.rpt
