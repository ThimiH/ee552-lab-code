cd $PROJ_ROOT/dc
rm -f reports/alu8_sweep.csv

for p in 10 5 3 2 1.5; do
    ./scripts/run_dc.sh alu8 $p > /dev/null
    tail -1 reports/alu8/summary.csv >> reports/alu8_sweep.csv
done

column -s, -t reports/alu8_sweep.csv
