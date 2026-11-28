source scripts/04_cts.tcl

# Skew, latency and number of clock-tree cells
report_clock_qor -type summary

# Highlight the cells CTS inserted (clock buffers and inverters)
change_selection [get_cells -hierarchical \
    -filter "ref_name=~*clkbuf* || ref_name=~*clkinv*"]
