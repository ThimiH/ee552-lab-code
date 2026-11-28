# =====================================================================
#  icc2/scripts/lab6_flow.tcl -- all Lab 6 stages in one run
#  Needs the block <design>_placed from Lab 5.
# =====================================================================
source scripts/04_cts.tcl
source scripts/05_route.tcl
source scripts/06_finish.tcl
if {[info exists ::env(ICC2_BATCH)]} { exit }
