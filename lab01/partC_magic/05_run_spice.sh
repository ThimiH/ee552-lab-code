cd ~/ee552/ee552-eXXyyy/magic

# Work on a copy so that Magic's output stays untouched
cp nand2.spice nand2_sim.spice

# Remove the final .end line, then append the stimulus (it has its own .end)
sed -i '/^\.end$/Id' nand2_sim.spice
cat nand2_stim.spice >> nand2_sim.spice

ngspice nand2_sim.spice
