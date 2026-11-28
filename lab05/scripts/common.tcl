# =====================================================================
#  icc2/scripts/common.tcl -- settings shared by all ICC2 stage scripts
#  Sourced at the start of every stage (Labs 5 and 6). Run from icc2/.
# =====================================================================

# ---- Design ---------------------------------------------------------
set DESIGN   alu8
if {[info exists ::env(DESIGN)]} { set DESIGN $::env(DESIGN) }
set CLK_PORT clk          ;# change for your design if needed
set RST_PORT rst_n        ;# change for your design if needed

# ---- Technology and library files (shared Sky130 folder) -----------
set LIB_DIR  ../libs/sky130
set TECH_TF  $LIB_DIR/skywater130_fd_sc_hd.tf
set REF_NDM  $LIB_DIR/ndm/sky130_fd_sc_hd.ndm
set TLUP     $LIB_DIR/skywater130.nominal.tluplus
set LAYERMAP $LIB_DIR/skywater130.mw2itf.map

# ---- Inputs from synthesis (Lab 3) ----------------------------------
set NETLIST  ../netlists/${DESIGN}_syn.v
set SDC      ../netlists/${DESIGN}_syn.sdc

# ---- Work library, reports and outputs ------------------------------
set LIB_NAME ${DESIGN}_lib
set WORK_LIB work/$LIB_NAME
set RPT      reports/$DESIGN
set OUT      outputs/$DESIGN
file mkdir work $RPT $OUT

# ---- Open a saved stage (block) of the design -----------------------
proc open_stage {stage} {
    global WORK_LIB LIB_NAME DESIGN
    if {[sizeof_collection [get_libs -quiet $LIB_NAME]] == 0} {
        open_lib $WORK_LIB
    }
    open_block ${LIB_NAME}:${DESIGN}_${stage}
    link_block
}

# ---- Connect the power pins of every cell to VDD / VSS --------------
# Sky130 cells: VPWR/VPB -> VDD, VGND/VNB -> VSS. Run again after any
# step that adds cells (placement, clock tree, fillers).
proc connect_pg {} {
    connect_pg_net -net VDD [get_pins -quiet -hierarchical {*/VPWR */VPB}]
    connect_pg_net -net VSS [get_pins -quiet -hierarchical {*/VGND */VNB}]
}
