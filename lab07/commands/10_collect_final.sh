cd $PROJ_ROOT
./scripts/collect_final.sh <design>

# Check the list of files - every "MISSING" line must be fixed
find final/<design> -type f | sort
