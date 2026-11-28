#!/usr/bin/env bash
# =====================================================================
#  pt/scripts/run_pt.sh -- batch STA + setup/hold summary
#  Run from the pt/ folder:
#      ./scripts/run_pt.sh <design> [period_ns|-] [hold_uncertainty_ns]
#  Examples:
#      ./scripts/run_pt.sh alu8            (constraints from DC)
#      ./scripts/run_pt.sh alu8 3          (what-if: 3 ns clock)
#      ./scripts/run_pt.sh alu8 - 0.8      (what-if: 0.8 ns hold margin)
# =====================================================================
DESIGN=${1:?"Usage: $0 <design> [period_ns|-] [hold_uncertainty_ns]"}
RPT=reports/${DESIGN}
mkdir -p "$RPT"
export DESIGN PT_BATCH=1
unset PT_PERIOD PT_HOLD_UNC
[ -n "$2" ] && [ "$2" != "-" ] && export PT_PERIOD=$2
[ -n "$3" ] && export PT_HOLD_UNC=$3

pt_shell -f scripts/pt_sta.tcl | tee "$RPT/pt.log"

echo "---------------- Timing summary (${PT_PERIOD:-SDC} ns) ----------------"
awk '/max_delay\/setup/ {m="setup"}
     /min_delay\/hold/  {m="hold"}
     /Critical Path Slack/    { if (!(m in w) || $4 < w[m]) w[m] = $4 }
     /Total Negative Slack/   { t[m] += $4 }
     /No. of Violating Paths/ { n[m] += $5 }
     END {
       f = "%-5s: WNS %8s  TNS %8s  violating paths %d\n"
       printf f, "setup", w["setup"], t["setup"], n["setup"]
       printf f, "hold",  w["hold"],  t["hold"],  n["hold"]
     }' "$RPT/qor.rpt" | tee "$RPT/summary.txt"
