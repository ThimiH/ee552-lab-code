# =====================================================================
#  icc2/scripts/02_powerplan.tcl -- Lab 5: power and ground network
# =====================================================================
source scripts/common.tcl
open_stage fp

# ---------------- 1. Power nets and logical connections -------------
# Sky130 cells: VPWR/VPB -> VDD, VGND/VNB -> VSS
create_net -power  VDD
create_net -ground VSS
connect_pg

# ---------------- 2. Core ring (met5 horizontal, met4 vertical) -----
create_pg_ring_pattern ring_pat \
    -horizontal_layer met5 -horizontal_width 1.6 -horizontal_spacing 1.7 \
    -vertical_layer   met4 -vertical_width   1.6 -vertical_spacing   1.7
set_pg_strategy ring_strat -core \
    -pattern {{name: ring_pat} {nets: {VDD VSS}} {offset: {2 2}}}

# ---------------- 3. Mesh of stripes over the core -------------------
create_pg_mesh_pattern mesh_pat -layers { \
    {{vertical_layer: met4}   {width: 1.6} {pitch: 25} \
     {spacing: interleaving} {offset: 6}} \
    {{horizontal_layer: met5} {width: 1.6} {pitch: 25} \
     {spacing: interleaving} {offset: 6}} }
set_pg_strategy mesh_strat -core \
    -pattern {{name: mesh_pat} {nets: {VDD VSS}}} \
    -extension {{stop: outermost_ring}}

# ---------------- 4. Standard-cell rails on met1 ---------------------
create_pg_std_cell_conn_pattern rail_pat -layers {met1}
set_pg_strategy rail_strat -core \
    -pattern {{name: rail_pat} {nets: {VDD VSS}}}

# ---------------- 5. Build everything and check it -------------------
compile_pg -strategies {ring_strat mesh_strat rail_strat}

check_pg_connectivity                          > $RPT/pg_connectivity.rpt
check_pg_drc                                   > $RPT/pg_drc.rpt
check_pg_missing_vias                          > $RPT/pg_missing_vias.rpt

save_block -as ${DESIGN}_pg
puts "== Stage pg saved: $LIB_NAME:${DESIGN}_pg"
