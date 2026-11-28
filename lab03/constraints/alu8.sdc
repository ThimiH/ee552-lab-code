# =====================================================================
#  constraints/alu8.sdc -- timing constraints for alu8 (EE552 Lab 3)
#  Units follow the Sky130 library: time in ns, capacitance in pF.
# =====================================================================

# Clock period: 10 ns (100 MHz) unless CLK_PERIOD is already set
if {![info exists CLK_PERIOD]} { set CLK_PERIOD 10.0 }

# ---- 1. Clock --------------------------------------------------------
create_clock -name clk -period $CLK_PERIOD [get_ports clk]
set_clock_uncertainty -setup 0.25 [get_clocks clk]
set_clock_uncertainty -hold  0.10 [get_clocks clk]
set_clock_transition  0.15 [get_clocks clk]

# ---- 2. Inputs and outputs (30 % of the period used outside) -------
set IO_DELAY [expr {0.3 * $CLK_PERIOD}]
set DATA_IN  [remove_from_collection [all_inputs] [get_ports {clk rst_n}]]

set_input_delay  -max $IO_DELAY -clock clk $DATA_IN
set_input_delay  -min 0.5       -clock clk $DATA_IN
set_output_delay -max $IO_DELAY -clock clk [all_outputs]
set_output_delay -min 0.5       -clock clk [all_outputs]

# ---- 3. Asynchronous reset: not timed ------------------------------
set_false_path -from [get_ports rst_n]

# ---- 4. Environment: what drives the inputs, what the outputs drive -
set_driving_cell -lib_cell sky130_fd_sc_hd__buf_2 -pin X $DATA_IN
set_load 0.02 [all_outputs]

# ---- 5. Design rules -------------------------------------------------
set_max_transition 1.5 [current_design]
set_max_fanout     16  [current_design]
