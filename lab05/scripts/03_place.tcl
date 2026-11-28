# =====================================================================
#  icc2/scripts/03_place.tcl -- Lab 5: placement and optimisation
# =====================================================================
source scripts/common.tcl
open_stage pg

# There is no scan chain in our designs
set_app_options -name place.coarse.continue_on_missing_scandef -value true

# ---------------- 1. Place and optimise ------------------------------
place_opt
connect_pg

# ---------------- 2. Checks and reports ------------------------------
check_legality -verbose                        > $RPT/place_legality.rpt
report_utilization                             > $RPT/place_utilization.rpt
report_qor -summary                            > $RPT/place_qor.rpt
report_timing -delay_type max -max_paths 5     > $RPT/place_timing_max.rpt
report_timing -delay_type min -max_paths 5     > $RPT/place_timing_min.rpt

# Quick global route, only to measure routing congestion
route_global -congestion_map_only true
report_congestion                              > $RPT/place_congestion.rpt

save_block -as ${DESIGN}_placed
save_lib
puts "== Stage placed saved: $LIB_NAME:${DESIGN}_placed"
