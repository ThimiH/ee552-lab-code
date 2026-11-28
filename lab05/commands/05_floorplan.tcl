source scripts/01_floorplan.tcl

# Size of the die and the core, number of rows, utilisation
get_attribute [current_block] boundary_bbox
report_utilization
