# The worst setup path, with nets, slopes and pins
report_timing -max_paths 1 -nets -transition_time -input_pins

# The worst hold path
report_timing -delay_type min -max_paths 1

# Worst slack, total negative slack and number of violations
report_global_timing

# Every endpoint and its slack, worst first (first 10)
report_timing -path_type end -max_paths 10

# The clock as PrimeTime sees it
report_clock -attributes -skew
