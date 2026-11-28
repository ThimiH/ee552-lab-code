#!/usr/bin/env bash
# =====================================================================
#  icc2/scripts/run_lab5.sh -- batch: setup, floorplan, PG, placement
#  Run from the icc2/ folder:  ./scripts/run_lab5.sh <design> [util]
#  Example:                    ./scripts/run_lab5.sh alu8 0.6
# =====================================================================
DESIGN=${1:?"Usage: $0 <design> [core_utilisation]"}
RPT=reports/${DESIGN}
mkdir -p "$RPT"
export DESIGN ICC2_BATCH=1
unset CORE_UTIL
[ -n "$2" ] && export CORE_UTIL=$2

icc2_shell -f scripts/lab5_flow.tcl | tee "$RPT/icc2_lab5.log"

echo "------------- Lab 5 summary (utilisation ${CORE_UTIL:-0.5}) -------------"
grep -m1 "Core area:" "$RPT/icc2_lab5.log"
grep -i -m2 "utilization" "$RPT/place_utilization.rpt"
grep -E "WNS|TNS" "$RPT/place_qor.rpt" | head -4
grep -i -m3 "overflow" "$RPT/place_congestion.rpt"
grep -c "^Error" "$RPT/icc2_lab5.log" | sed 's/^/Errors in log: /'
