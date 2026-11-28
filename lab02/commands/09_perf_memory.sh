# Run the simulation under GNU time; -v gives CPU, time and memory
/usr/bin/time -v -o reports/alu8/sim_perf.txt \
    ./alu8_simv -cm line+cond+fsm+tgl+branch -cm_dir alu8_cov.vdb \
    -l reports/alu8/sim.log

# The lines that matter
grep -E "Elapsed|Percent of CPU|User time|System time|Maximum resident" \
    reports/alu8/sim_perf.txt

# VCS prints its own CPU time and memory use at the end of the run
grep -E "CPU Time|Data structure size" reports/alu8/sim.log
