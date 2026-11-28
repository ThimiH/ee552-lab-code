# =====================================================================
#  icc2/scripts/05_route.tcl -- Lab 6: signal routing
# =====================================================================
source scripts/common.tcl
open_stage cts

# ---------------- 1. Check that the design can be routed --------------
check_routability                           > $RPT/route_routability.rpt

# ---------------- 2. Global, track and detail routing -----------------
route_auto -max_detail_route_iterations 30

# ---------------- 3. Post-route optimisation (timing with real wires) --
route_opt
connect_pg

# ---------------- 4. Checks and reports -------------------------------
check_routes                                > $RPT/route_drc.rpt
check_lvs                                   > $RPT/route_lvs.rpt
report_qor -summary                         > $RPT/route_qor.rpt
report_timing -delay_type max -max_paths 5  > $RPT/route_timing_max.rpt
report_timing -delay_type min -max_paths 5  > $RPT/route_timing_min.rpt

save_block -as ${DESIGN}_routed
puts "== Stage routed saved: $LIB_NAME:${DESIGN}_routed"
