#!/usr/bin/env bash
# =====================================================================
#  power/scripts/run_signoff.sh -- batch post-route STA + power
#  Run from the power/ folder:
#      ./scripts/run_signoff.sh <design> [saif|vectorless] [toggle_rate]
#  Examples:
#      ./scripts/run_signoff.sh alu8                 (SAIF from Lab 2)
#      ./scripts/run_signoff.sh alu8 vectorless 0.2
# =====================================================================
DESIGN=${1:?"Usage: $0 <design> [saif|vectorless] [toggle_rate]"}
export DESIGN PWR_BATCH=1
export PWR_MODE=${2:-saif}
unset TOGGLE_RATE
[ -n "$3" ] && export TOGGLE_RATE=$3
RPT=reports/${DESIGN}/${PWR_MODE}
mkdir -p "$RPT"

pt_shell -f scripts/signoff.tcl | tee "$RPT/signoff.log"

echo "------------- ${DESIGN}: ${PWR_MODE} ${TOGGLE_RATE} -------------"
grep -A4 "Setup violations\|Hold violations" "$RPT/sta_slack_summary.rpt" \
    | head -12
grep -E "Switching Power|Internal Power|Leakage Power|Total Power" \
    "$RPT/power.rpt"
