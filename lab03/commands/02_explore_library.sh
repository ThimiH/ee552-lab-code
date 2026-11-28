# The library files: .lib (readable text) and .db (compiled, used by DC)
ls -lh ../libs/sky130/

# How many cells does the library have?
grep -c "^ *cell *(" ../libs/sky130/sky130_fd_sc_hd__tt_025C_1v80.lib

# Look at one cell: a 2-input NAND with drive strength 1
grep -n -A30 'cell ("sky130_fd_sc_hd__nand2_1")' \
    ../libs/sky130/sky130_fd_sc_hd__tt_025C_1v80.lib | less
