# =====================================================================
#  icc2/scripts/06_finish.tcl -- Lab 6: fillers, final checks, outputs
# =====================================================================
source scripts/common.tcl
open_stage routed

# ---------------- 1. Fill the empty spaces in the rows ----------------
# Decap cells first (they also stabilise the supply), then plain fillers
set FILLERS [get_lib_cells {*/sky130_fd_sc_hd__decap_12 \
    */sky130_fd_sc_hd__decap_8 */sky130_fd_sc_hd__decap_4 \
    */sky130_fd_sc_hd__fill_8 */sky130_fd_sc_hd__fill_4 \
    */sky130_fd_sc_hd__fill_2 */sky130_fd_sc_hd__fill_1}]
create_stdcell_fillers -lib_cells $FILLERS -prefix FILLER
connect_pg
catch {remove_stdcell_fillers_with_violation}

# ---------------- 2. Final physical checks ----------------------------
check_routes                                 > $RPT/final_drc.rpt
check_lvs                                    > $RPT/final_lvs.rpt
check_pg_connectivity                        > $RPT/final_pg_connectivity.rpt

# ---------------- 3. Final reports (Project Step 8) -------------------
report_qor -summary                          > $RPT/final_qor.rpt
report_timing -delay_type max -max_paths 10  > $RPT/final_timing_max.rpt
report_timing -delay_type min -max_paths 10  > $RPT/final_timing_min.rpt
report_utilization                           > $RPT/final_utilization.rpt
report_design                                > $RPT/final_area_summary.rpt
report_clock_qor                             > $RPT/final_clock_tree.rpt
catch {report_clock_tree -summary            > $RPT/final_report_clock_tree.rpt}
report_power                                 > $RPT/final_power.rpt

save_block -as ${DESIGN}_final
save_lib
open_stage final

# ---------------- 4. Output files -------------------------------------
# Netlist for timing/power analysis (no power pins, no physical cells)
write_verilog -exclude {pg_objects physical_only_cells \
    leaf_module_declarations} $OUT/${DESIGN}_final.v
# Netlist with power pins and all cells (for LVS)
write_verilog -exclude {leaf_module_declarations} $OUT/${DESIGN}_final_pg.v

write_sdc -output $OUT/${DESIGN}_final.sdc
write_sdf $OUT/${DESIGN}_final.sdf
write_parasitics -output $OUT/${DESIGN}_final

# Placement and routing in text form (DEF)
write_def $OUT/${DESIGN}_final.def

# Layout for fabrication (GDSII), with the standard-cell layouts merged
set CELL_GDS [glob -nocomplain $LIB_DIR/gds/*.gds]
if {[llength $CELL_GDS] > 0} {
    write_gds -merge_files $CELL_GDS $OUT/${DESIGN}_final.gds
} else {
    write_gds $OUT/${DESIGN}_final.gds
}

# Abstract view for block-level integration (LEF): outline, pins and
# blockages only
create_frame -block_all true
write_lef -design ${DESIGN}_final $OUT/${DESIGN}.lef

puts "== Outputs written to icc2/$OUT"
