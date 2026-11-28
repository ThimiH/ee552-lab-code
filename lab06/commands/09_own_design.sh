cd $PROJ_ROOT/icc2
./scripts/run_lab5.sh <design> 0.5
./scripts/run_lab6.sh <design>

# Large outputs? Check the sizes before committing (GitHub limit: 100 MB)
du -sh outputs/<design>/*
