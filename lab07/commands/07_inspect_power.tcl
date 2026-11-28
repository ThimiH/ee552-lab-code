# Total power and its split into internal / switching / leakage
report_power

# Power of every instance level and of the worst cells
report_power -hierarchy
report_power -cell_power -nworst 10

# Activity: how many nets got a value, and from where
report_switching_activity
