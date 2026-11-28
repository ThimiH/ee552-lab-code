#!/usr/bin/env bash
# =====================================================================
#  scripts/collect_final.sh -- EE552: collect all project deliverables
#  Run from anywhere in the repository:  scripts/collect_final.sh <design>
#  Creates final/<design>/ and final/<design>_final.zip
# =====================================================================
D=${1:?"Usage: $0 <design>"}
cd "$(dirname "$0")/.." || exit 1
F=final/$D
rm -rf "$F"
mkdir -p "$F"/{rtl,outputs,reports}

grab() {   # grab <source> <destination folder> [new name]
    if [ -e "$1" ]; then
        cp -r "$1" "$2/${3:-$(basename "$1")}"
    else
        echo "  MISSING: $1"
    fi
}

echo ">> Final design files (Step 8)"
grab icc2/outputs/$D/${D}_final.v   "$F/outputs"
grab icc2/outputs/$D/${D}_final.def "$F/outputs"
grab icc2/outputs/$D/${D}_final.gds "$F/outputs"
grab icc2/outputs/$D/${D}.lef       "$F/outputs"
cp rtl/*.v "$F/rtl/" 2>/dev/null

echo ">> Required reports (Steps 1-8)"
R=$F/reports
grab vcs/reports/$D/perf_summary.txt            "$R" step1_vcs_perf_memory.txt
grab vcs/reports/$D/coverage/dashboard.txt      "$R" step1_vcs_coverage.txt
grab dc/reports/$D/qor.rpt                      "$R" step2_dc_qor.rpt
grab netlists/${D}_syn.v                        "$R" step4_dc_netlist.v
grab formality/reports/$D/status.rpt            "$R" step3_formality_status.rpt
for f in 1_timing 2_timing_min 2_timing_max 3_timing_summary 4_clock \
         5_clock_timing slack_summary violations; do
    grab pt/reports/$D/$f.rpt                   "$R" step5_pt_$f.rpt
done
grab icc2/reports/$D/final_area_summary.rpt     "$R" step8_area_summary.rpt
grab icc2/reports/$D/final_utilization.rpt      "$R" step8_utilization.rpt
grab icc2/reports/$D/final_clock_tree.rpt       "$R" step8_clock_tree.rpt
grab icc2/reports/$D/final_drc.rpt              "$R" step6_icc2_drc.rpt
grab icc2/reports/$D/final_lvs.rpt              "$R" step6_icc2_lvs.rpt
grab power/reports/$D/saif/power.rpt            "$R" step7_power_saif.rpt
grab power/reports/$D/vectorless/power.rpt      "$R" step7_power_vectorless.rpt
grab power/reports/$D/saif/sta_slack_summary.rpt "$R" step7_postroute_slack.rpt

(cd final && zip -qr ${D}_final.zip $D)
echo ">> Done: final/$D/ and final/${D}_final.zip"
du -sh final/${D}_final.zip
