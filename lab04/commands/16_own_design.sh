cd $PROJ_ROOT/formality
./scripts/run_fm.sh <design>

cd ../pt
./scripts/run_pt.sh <design>
less reports/<design>/slack_summary.rpt
