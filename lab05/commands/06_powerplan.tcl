source scripts/02_powerplan.tcl

# All three checks should report no errors
sh cat reports/alu8/pg_connectivity.rpt
sh cat reports/alu8/pg_drc.rpt
sh cat reports/alu8/pg_missing_vias.rpt
