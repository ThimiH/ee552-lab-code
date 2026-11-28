# =====================================================================
#  pt/scripts/pt_sta.tcl -- EE552 Lab 4: static timing analysis
#  Pre-layout STA of the DC netlist (ideal clock, no wire parasitics)
#
#  Run from the pt/ folder, interactively:   pt_shell
#                                            source scripts/pt_sta.tcl
#  or in batch mode with scripts/run_pt.sh.
#  Environment variables (optional):
#     DESIGN       top module (default alu8)
#     PT_PERIOD    analyse at another clock period (what-if)
#     PT_HOLD_UNC  use another hold uncertainty in ns (what-if)
#     PT_BATCH     if set, exit at the end
# =====================================================================

set DESIGN alu8
if {[info exists ::env(DESIGN)]} { set DESIGN $::env(DESIGN) }
set RPT reports/$DESIGN
file mkdir $RPT

# ---------------- 1. Library and netlist -----------------------------
set_app_var search_path [list . ../libs/sky130]
set_app_var link_path   [list * sky130_fd_sc_hd__tt_025C_1v80.db]

read_verilog ../netlists/${DESIGN}_syn.v
current_design $DESIGN
link_design

# ---------------- 2. Constraints -------------------------------------
if {[info exists ::env(PT_PERIOD)]} {
    # What-if: original SDC re-applied with a different clock period
    set CLK_PERIOD $::env(PT_PERIOD)
    source -echo ../constraints/${DESIGN}.sdc
} else {
    # Normal case: the constraints written by Design Compiler
    read_sdc -echo ../netlists/${DESIGN}_syn.sdc
}
if {[info exists ::env(PT_HOLD_UNC)]} {
    set_clock_uncertainty -hold $::env(PT_HOLD_UNC) [all_clocks]
}

# ---------------- 3. Timing update and checks -------------------------
update_timing -full
check_timing -verbose                               > $RPT/check_timing.rpt

# ---------------- 4. Part I: required reports ------------------------
report_timing                                       > $RPT/1_timing.rpt
report_timing -delay_type max -max_paths 5 \
    -nets -transition_time -input_pins              > $RPT/2_timing_max.rpt
report_timing -delay_type min -max_paths 5 \
    -nets -transition_time -input_pins              > $RPT/2_timing_min.rpt
report_timing -path_type summary -max_paths 20      > $RPT/3_timing_summary.rpt
report_clock -attributes -skew                      > $RPT/4_clock.rpt
# report_clock_tree is an ICC2 command (Lab 6). Before CTS PrimeTime
# reports the (ideal) clock network with report_clock_timing:
report_clock_timing -type summary                   > $RPT/5_clock_timing.rpt

# ---------------- 5. Part II: slack and violations ---------------------
report_global_timing                                > $RPT/slack_summary.rpt
report_constraint -all_violators                    > $RPT/violations.rpt
report_analysis_coverage                            > $RPT/analysis_coverage.rpt
report_qor                                          > $RPT/qor.rpt

puts "=============================================================="
puts " PrimeTime analysis of $DESIGN finished. Reports: pt/$RPT"
puts "=============================================================="

if {[info exists ::env(PT_BATCH)]} { exit }
