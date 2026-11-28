# =====================================================================
#  icc2/scripts/00_setup.tcl -- Lab 5: library, netlist, technology
# =====================================================================
source scripts/common.tcl

# ---------------- 1. Design library ---------------------------------
# Start from scratch every time (the old work library is deleted)
if {[file exists $WORK_LIB]} { file delete -force $WORK_LIB }
create_lib $WORK_LIB -technology $TECH_TF -ref_libs $REF_NDM

# ---------------- 2. Netlist from synthesis -------------------------
read_verilog -top $DESIGN $NETLIST
link_block

# ---------------- 3. Technology settings ----------------------------
# The .tf file has no routing directions: set the Sky130 convention
set_attribute [get_layers {li1 met2 met4}] routing_direction vertical
set_attribute [get_layers {met1 met3 met5}] routing_direction horizontal
set_ignored_layers -min_routing_layer met1 -max_routing_layer met5

# Wire resistance/capacitance tables (TLU+) for timing estimation
read_parasitic_tech -tlup $TLUP -layermap $LAYERMAP -name nominal
set_parasitic_parameters -late_spec nominal -early_spec nominal

# ---------------- 4. Timing constraints from synthesis --------------
read_sdc $SDC

# ---------------- 5. Cells the tools must not use -------------------
set_dont_use [get_lib_cells -quiet {*/*sparecell* */*probe* */*lpflow*}]

save_block -as ${DESIGN}_init
puts "== Stage init saved: $LIB_NAME:${DESIGN}_init"
