#!/usr/bin/env bash
# =====================================================================
#  dc/scripts/run_dc.sh -- batch synthesis + one-line summary
#  Run from the dc/ folder:   ./scripts/run_dc.sh <design> [period_ns]
#  Example:                   ./scripts/run_dc.sh alu8 5
# =====================================================================
set -e
DESIGN=${1:?"Usage: $0 <design> [clock_period_ns]"}
PERIOD=${2:-}
RPT=reports/${DESIGN}
mkdir -p "$RPT"

export DESIGN DC_BATCH=1
[ -n "$PERIOD" ] && export CLK_PERIOD=$PERIOD

dc_shell -f scripts/dc_syn.tcl | tee "$RPT/dc.log"

# ---- Summary (worst slack, total negative slack, area, power) ------
WNS=$(grep "Critical Path Slack" "$RPT/qor.rpt" \
      | awk '{print $4}' | sort -g | head -1)
TNS=$(grep "Total Negative Slack" "$RPT/qor.rpt" | awk '{s+=$4} END {print s}')
AREA=$(grep "Cell Area:" "$RPT/qor.rpt" | head -1 | awk '{print $3}')
CELLS=$(grep "Leaf Cell Count:" "$RPT/qor.rpt" | awk '{print $4}')
DYN=$(grep "Total Dynamic Power" "$RPT/power.rpt" | awk '{print $5, $6}')
LEAK=$(grep "Cell Leakage Power" "$RPT/power.rpt" | awk '{print $5, $6}')

echo "design,period_ns,wns_ns,tns_ns,cell_area_um2,cells,dyn_power,leakage" \
    > "$RPT/summary.csv"
echo "$DESIGN,${PERIOD:-sdc},$WNS,$TNS,$AREA,$CELLS,$DYN,$LEAK" \
    >> "$RPT/summary.csv"
column -s, -t "$RPT/summary.csv"
grep -q "Error" "$RPT/dc.log" && echo "!! Errors found - check $RPT/dc.log"
exit 0
