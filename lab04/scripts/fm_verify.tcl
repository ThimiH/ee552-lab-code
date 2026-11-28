# =====================================================================
#  formality/scripts/fm_verify.tcl -- EE552 Lab 4: equivalence check
#  Reference      = RTL         (rtl/*.v, list in dc/scripts/<design>_rtl.f)
#  Implementation = DC netlist  (netlists/<design>_syn.v)
#
#  Run from the formality/ folder, interactively:  fm_shell
#                                                  source scripts/fm_verify.tcl
#  or in batch mode with scripts/run_fm.sh.
#  Environment variables (optional): DESIGN (default alu8), FM_BATCH
# =====================================================================

set DESIGN alu8
if {[info exists ::env(DESIGN)]} { set DESIGN $::env(DESIGN) }

set LIB_DB ../libs/sky130/sky130_fd_sc_hd__tt_025C_1v80.db
set RPT    reports/$DESIGN
file mkdir $RPT

# ---------------- 1. Guidance from Design Compiler (SVF) ------------
set_svf ../netlists/${DESIGN}.svf

# ---------------- 2. Technology library (shared by both designs) ----
read_db $LIB_DB

# ---------------- 3. Reference design: the RTL ----------------------
# Same file list as synthesis; its paths (../rtl/...) also work here
set RTL_FILES {}
set fh [open ../dc/scripts/${DESIGN}_rtl.f r]
foreach line [split [read $fh] "\n"] {
    set line [string trim $line]
    if {$line ne "" && ![string match "#*" $line]} {
        lappend RTL_FILES $line
    }
}
close $fh

read_sverilog -r $RTL_FILES
set_top r:/WORK/$DESIGN

# ---------------- 4. Implementation design: the netlist -------------
read_verilog -i ../netlists/${DESIGN}_syn.v
set_top i:/WORK/$DESIGN

# ---------------- 5. Match and verify --------------------------------
match
report_unmatched_points          > $RPT/unmatched_points.rpt

set ok [verify]

# ---------------- 6. Reports -----------------------------------------
report_status                    > $RPT/status.rpt
report_setup_status              > $RPT/setup_status.rpt
report_matched_points            > $RPT/matched_points.rpt
report_failing_points            > $RPT/failing_points.rpt
report_aborted_points            > $RPT/aborted_points.rpt
catch {report_guidance -summary  > $RPT/svf_guidance.rpt}

puts "=============================================================="
if {$ok} {
    puts " Formality: $DESIGN netlist is EQUIVALENT to the RTL"
} else {
    puts " Formality: verification FAILED - see $RPT/failing_points.rpt"
}
puts "=============================================================="

if {[info exists ::env(FM_BATCH)]} { exit }
