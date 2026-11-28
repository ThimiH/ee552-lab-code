# =====================================================================
#  icc2/scripts/01_floorplan.tcl -- Lab 5: floorplan, pins, tap cells
# =====================================================================
source scripts/common.tcl
open_stage init

# Core utilisation: cell area / core area (default 0.5 = 50 %)
set CORE_UTIL 0.5
if {[info exists ::env(CORE_UTIL)]} { set CORE_UTIL $::env(CORE_UTIL) }

# ---------------- 1. Die and core ------------------------------------
# Square core, 12 um between core and die edge for the power ring
initialize_floorplan -core_utilization $CORE_UTIL \
    -side_ratio 1.0 -core_offset "12.0 12.0 12.0 12.0"

# ---------------- 2. I/O pins ------------------------------------------
# Sides: 1 = left, 2 = top, 3 = right, 4 = bottom
set DATA_IN [remove_from_collection [all_inputs] \
                 [get_ports [list $CLK_PORT $RST_PORT]]]
set_block_pin_constraints -self -allowed_layers {met2 met3}
set_individual_pin_constraints -ports $DATA_IN -sides 1
set_individual_pin_constraints -ports [all_outputs] -sides 3
set_individual_pin_constraints -ports [get_ports [list $CLK_PORT $RST_PORT]] \
    -sides 2
place_pins -self

# ---------------- 3. Well-tap cells (needed in Sky130 hd) ------------
create_tap_cells -lib_cell [get_lib_cells */sky130_fd_sc_hd__tapvpwrvgnd_1] \
    -distance 14 -pattern stagger -prefix TAP

# ---------------- 4. Reports -----------------------------------------
report_utilization > $RPT/fp_utilization.rpt
if {![catch {get_attribute [current_block] core_area_area} ca]} {
    puts "Core area: $ca um^2"
}

save_block -as ${DESIGN}_fp
puts "== Stage fp saved: $LIB_NAME:${DESIGN}_fp"
