#!/usr/bin/env bash
# =====================================================================
#  scripts/env.sh -- EE552 project environment
#  Usage (from anywhere inside the repo):   source scripts/env.sh
# =====================================================================

# Absolute path of the repository root (the folder above scripts/)
export PROJ_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Shared, read-only Sky130 library on the lab server (do NOT copy it)
export EE552_LIB="/home/vlsi_lab/Documents/sky130_library"

# Link the shared library into the project once (libs/ is not tracked by git)
if [ ! -e "$PROJ_ROOT/libs/sky130" ]; then
    ln -s "$EE552_LIB" "$PROJ_ROOT/libs/sky130"
fi

# Quick sanity check of the Synopsys tools used in this course
for t in vcs verdi dc_shell fm_shell pt_shell icc2_shell pwr_shell; do
    if command -v "$t" > /dev/null; then
        printf "  %-11s OK\n" "$t"
    else
        printf "  %-11s NOT FOUND\n" "$t"
    fi
done
echo "PROJ_ROOT = $PROJ_ROOT"
