# Start pt_shell with:   PT_PERIOD=3 pt_shell
source scripts/pt_sta.tcl

# 1. The worst path: note a weak cell on it (e.g. a _1 drive strength)
report_timing -max_paths 1 -input_pins

# 2. Stronger versions of the same gate that could replace it
get_alternative_lib_cells <cell_instance>

# 3. What-if: swap in a stronger cell and see the new slack
#    (only in PrimeTime's memory - the netlist file is not changed)
size_cell <cell_instance> <stronger_lib_cell>
report_timing -max_paths 1
