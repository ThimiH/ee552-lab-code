# =====================================================================
#  icc2/scripts/lab5_flow.tcl -- all Lab 5 stages in one run
# =====================================================================
source scripts/00_setup.tcl
source scripts/01_floorplan.tcl
source scripts/02_powerplan.tcl
source scripts/03_place.tcl
if {[info exists ::env(ICC2_BATCH)]} { exit }
