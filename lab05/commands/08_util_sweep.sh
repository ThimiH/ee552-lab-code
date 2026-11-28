cd $PROJ_ROOT/icc2

# Each run starts again from the netlist (about 1-2 minutes for alu8)
for u in 0.3 0.5 0.7 0.85; do
    echo "########## utilisation $u ##########"
    ./scripts/run_lab5.sh alu8 $u | tail -12
done
