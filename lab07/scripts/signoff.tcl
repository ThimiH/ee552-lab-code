# =====================================================================
#  power/scripts/signoff.tcl -- EE552 Lab 7: post-route STA and power
#  (PrimeTime with PrimePower power analysis enabled, run in pt_shell)
#
#  Run from the power/ folder, interactively:  pt_shell
#                                              source scripts/signoff.tcl
#  or in batch mode with scripts/run_signoff.sh.
#  Environment variables (optional):
#     DESIGN       top module (default alu8)
#     PWR_MODE     vectorless | saif           (default saif)
#     TOGGLE_RATE  default toggle rate for vectorless analysis (0.1)
#     PWR_BATCH    if set, exit at the end
# =====================================================================

set DESIGN alu8
if {[info exists ::env(DESIGN)]} { set DESIGN $::env(DESIGN) }
set PWR_MODE saif
if {[info exists ::env(PWR_MODE)]} { set PWR_MODE $::env(PWR_MODE) }
set TOGGLE_RATE 0.1
if {[info exists ::env(TOGGLE_RATE)]} { set TOGGLE_RATE $::env(TOGGLE_RATE) }

set PNR ../icc2/outputs/$DESIGN
set RPT reports/$DESIGN/$PWR_MODE
file mkdir $RPT

# ---------------- 1. Power analysis on, library ----------------------
set_app_var power_enable_analysis true
set_app_var power_analysis_mode   averaged
set_app_var search_path [list . ../libs/sky130]
set_app_var link_path   [list * sky130_fd_sc_hd__tt_025C_1v80.db]

# ---------------- 2. Routed design from ICC2 (Lab 6) ------------------
read_verilog $PNR/${DESIGN}_final.v
current_design $DESIGN
link_design
read_sdc $PNR/${DESIGN}_final.sdc
set_propagated_clock [all_clocks]

# Extracted wire R and C (ICC2 adds the corner name to the file name)
set SPEF [lindex [glob $PNR/${DESIGN}_final*.spef*] 0]
puts "Reading parasitics from $SPEF"
read_parasitics -format spef $SPEF

update_timing -full

# ---------------- 3. Post-route (sign-off) timing ---------------------
report_annotated_parasitics                    > $RPT/sta_parasitics.rpt
report_global_timing                           > $RPT/sta_slack_summary.rpt
report_timing -delay_type max -max_paths 5 \
    -nets -transition_time -input_pins         > $RPT/sta_timing_max.rpt
report_timing -delay_type min -max_paths 5     > $RPT/sta_timing_min.rpt
report_clock_timing -type skew                 > $RPT/sta_clock_skew.rpt
report_clock_timing -type latency              > $RPT/sta_clock_latency.rpt

# ---------------- 4. Switching activity --------------------------------
if {$PWR_MODE eq "saif"} {
    # Activity recorded by the RTL simulation of Lab 2
    read_saif ../vcs/${DESIGN}_rtl.saif -strip_path ${DESIGN}_tb/dut
} else {
    # Vectorless: the same assumed activity on every primary input
    set_app_var power_default_toggle_rate       $TOGGLE_RATE
    set_app_var power_default_static_probability 0.5
}
report_switching_activity                      > $RPT/activity.rpt

# ---------------- 5. Power ---------------------------------------------
update_power
report_power                                   > $RPT/power.rpt
report_power -hierarchy                        > $RPT/power_hierarchy.rpt
catch {report_power -cell_power -nworst 15     > $RPT/power_top_cells.rpt}

puts "=============================================================="
puts " Sign-off of $DESIGN ($PWR_MODE) finished. Reports: power/$RPT"
puts "=============================================================="

if {[info exists ::env(PWR_BATCH)]} { exit }
