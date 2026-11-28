# =====================================================================
#  icc2/scripts/04_cts.tcl -- Lab 6: clock-tree synthesis
# =====================================================================
source scripts/common.tcl
open_stage placed

# ---------------- 1. CTS settings -------------------------------------
# Build the tree only from clock buffers and clock inverters
set CTS_CELLS [get_lib_cells {*/sky130_fd_sc_hd__clkbuf_* \
                              */sky130_fd_sc_hd__clkinv_*}]
set_lib_cell_purpose -exclude cts [get_lib_cells */*]
set_lib_cell_purpose -include cts $CTS_CELLS

# Targets: small skew; route clock nets on met2-met4
set_clock_tree_options -target_skew 0.10 -clocks [all_clocks]
set_clock_routing_rules -min_routing_layer met2 -max_routing_layer met4

# ---------------- 2. Build, route and optimise the clock tree ---------
# clock_opt also switches the clocks from ideal to propagated and
# fixes hold violations now that the real clock skew is known
clock_opt
connect_pg

# ---------------- 3. Reports -----------------------------------------
report_clock_qor -type summary              > $RPT/cts_clock_qor.rpt
report_clock_timing -type skew              > $RPT/cts_skew.rpt
report_qor -summary                         > $RPT/cts_qor.rpt
report_timing -delay_type max -max_paths 5  > $RPT/cts_timing_max.rpt
report_timing -delay_type min -max_paths 5  > $RPT/cts_timing_min.rpt

save_block -as ${DESIGN}_cts
puts "== Stage cts saved: $LIB_NAME:${DESIGN}_cts"
