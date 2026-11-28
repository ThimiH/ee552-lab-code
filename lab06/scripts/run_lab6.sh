#!/usr/bin/env bash
# =====================================================================
#  icc2/scripts/run_lab6.sh -- batch: CTS, routing, fillers, outputs
#  Run from the icc2/ folder (after run_lab5.sh):
#      ./scripts/run_lab6.sh <design>
# =====================================================================
DESIGN=${1:?"Usage: $0 <design>"}
RPT=reports/${DESIGN}
mkdir -p "$RPT"
export DESIGN ICC2_BATCH=1

icc2_shell -f scripts/lab6_flow.tcl | tee "$RPT/icc2_lab6.log"

echo "------------------------- Lab 6 summary -------------------------"
for s in place cts route final; do
    echo "--- $s:"
    grep -E "WNS|TNS" "$RPT/${s}_qor.rpt" 2>/dev/null | head -4
done
echo "--- routing DRC / LVS:"
grep -i -m3 "violation\|total" "$RPT/final_drc.rpt"
grep -i -m3 "short\|open\|floating" "$RPT/final_lvs.rpt"
echo "--- output files:"
ls -lh "outputs/${DESIGN}/"
grep -c "^Error" "$RPT/icc2_lab6.log" | sed 's/^/Errors in log: /'
