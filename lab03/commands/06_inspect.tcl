# Summary of the result: timing, area, cell count
report_qor

# The single worst (critical) setup path, in full detail
report_timing -max_paths 1 -input_pins -transition_time

# How many flip-flops did DC infer? Which cells are they?
sizeof_collection [all_registers]
report_cell [all_registers]

# Which library cells were used, and how many of each
report_reference -nosplit

# Any timing problems with the constraints themselves?
check_timing
