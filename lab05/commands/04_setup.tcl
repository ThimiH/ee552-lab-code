source scripts/00_setup.tcl

# What did we load?
report_ref_libs
sizeof_collection [get_cells]
get_attribute [get_layers {met1 met2 met3 met4 met5}] routing_direction
