# Were the parasitics of every net read from the SPEF file?
report_annotated_parasitics

# Post-route timing with the real clock tree and real wires
report_global_timing
report_timing -max_paths 1 -nets -transition_time -input_pins
report_timing -delay_type min -max_paths 1

# The real clock tree: latency and skew
report_clock_timing -type skew
