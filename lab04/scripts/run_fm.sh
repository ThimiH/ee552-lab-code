#!/usr/bin/env bash
# =====================================================================
#  formality/scripts/run_fm.sh -- batch equivalence check
#  Run from the formality/ folder:   ./scripts/run_fm.sh <design>
# =====================================================================
DESIGN=${1:?"Usage: $0 <design>"}
mkdir -p "reports/${DESIGN}"
export DESIGN FM_BATCH=1

fm_shell -f scripts/fm_verify.tcl | tee "reports/${DESIGN}/fm.log"

echo "---------------- Verification summary ----------------"
grep -A12 "Verification Results" "reports/${DESIGN}/status.rpt"
