# =====================================================================
#  dc/scripts/dc_syn.tcl -- EE552 Lab 3: logic synthesis with
#  Synopsys Design Compiler and the SkyWater 130 nm library
#
#  Run from the dc/ folder, interactively:   dc_shell
#                                             source scripts/dc_syn.tcl
#  or in batch mode with scripts/run_dc.sh.
#  Environment variables (optional):
#     DESIGN      top module name           (default alu8)
#     CLK_PERIOD  clock period in ns        (default: value in the SDC)
#     DC_BATCH    if set, exit at the end
# =====================================================================

# ---------------- 0. Settings ----------------------------------------
set DESIGN  alu8
if {[info exists ::env(DESIGN)]}     { set DESIGN $::env(DESIGN) }
if {[info exists ::env(CLK_PERIOD)]} { set CLK_PERIOD $::env(CLK_PERIOD) }

set LIB_DIR ../libs/sky130
set LIB_DB  sky130_fd_sc_hd__tt_025C_1v80.db
set RPT     reports/$DESIGN
set OUT     ../netlists
file mkdir $RPT $OUT

# ---------------- 1. Libraries -----------------------------------------
set_app_var search_path    [list . $LIB_DIR]
set_app_var target_library $LIB_DB
set_app_var link_library   [list * $LIB_DB]

# Record every optimisation for Formality (Lab 4)
set_svf $OUT/${DESIGN}.svf

# ---------------- 2. Read the RTL ------------------------------------
# Start clean if the script is sourced again in the same session
remove_design -all

set RTL_FILES {}
set fh [open scripts/${DESIGN}_rtl.f r]
foreach line [split [read $fh] "\n"] {
    set line [string trim $line]
    if {$line ne "" && ![string match "#*" $line]} {
        lappend RTL_FILES $line
    }
}
close $fh
puts "RTL files: $RTL_FILES"

define_design_lib WORK -path ./WORK
analyze -format sverilog $RTL_FILES
elaborate $DESIGN
current_design $DESIGN
link
check_design > $RPT/check_design_pre.rpt

# ---------------- 3. Constraints -------------------------------------
source -echo -verbose ../constraints/${DESIGN}.sdc
check_timing > $RPT/check_timing.rpt

# ---------------- 4. Synthesis ---------------------------------------
# No "assign" statements or tri-states in the netlist (needed by ICC2)
set_fix_multiple_port_nets -all -buffer_constants
set_app_var verilogout_no_tri true

compile_ultra -no_autoungroup

# Make all names legal Verilog for the downstream tools
change_names -rules verilog -hierarchy

# ---------------- 5. Reports -----------------------------------------
report_qor                                        > $RPT/qor.rpt
report_timing -delay_type max -max_paths 10 \
    -transition_time -nets -input_pins            > $RPT/timing_max.rpt
report_timing -delay_type min -max_paths 10       > $RPT/timing_min.rpt
report_constraint -all_violators    > $RPT/constraint_violators.rpt
report_area -hierarchy                            > $RPT/area.rpt
report_power                                      > $RPT/power.rpt
report_reference -nosplit                         > $RPT/cell_usage.rpt
report_clock -attributes                          > $RPT/clocks.rpt
check_design                                      > $RPT/check_design_post.rpt

# ---------------- 6. Outputs for the next tools ----------------------
write -format verilog -hierarchy -output $OUT/${DESIGN}_syn.v
write -format ddc     -hierarchy -output $OUT/${DESIGN}.ddc
write_sdc  $OUT/${DESIGN}_syn.sdc
write_sdf  $OUT/${DESIGN}_syn.sdf
set_svf -off

puts "=============================================================="
puts " Synthesis of $DESIGN finished. Reports: dc/$RPT"
puts " Netlist:     netlists/${DESIGN}_syn.v"
puts " Constraints: netlists/${DESIGN}_syn.sdc"
puts "=============================================================="

if {[info exists ::env(DC_BATCH)]} { exit }
