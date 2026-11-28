#!/usr/bin/env bash
# =====================================================================
#  vcs/scripts/run_vcs.sh -- EE552 Lab 2: VCS + coverage + Verdi
#
#  Run from the vcs/ folder:
#      ./scripts/run_vcs.sh <design> [compile|sim|cov|wave|all]
#  Examples:
#      ./scripts/run_vcs.sh alu8            (same as "all")
#      SIM_ARGS="+ntests=20" ./scripts/run_vcs.sh alu8 sim
#
#  Conventions (follow them for your own project):
#      scripts/<design>.f   file list (RTL first, testbench last)
#      <design>_tb          name of the testbench top module
#      dut                  instance name of the design in the testbench
# =====================================================================
set -e

DESIGN=${1:?"Usage: $0 <design> [compile|sim|cov|wave|all]"}
STAGE=${2:-all}

TOP=${DESIGN}_tb
FLIST=scripts/${DESIGN}.f
SIMV=${DESIGN}_simv
VDB=${DESIGN}_cov.vdb
RPT=reports/${DESIGN}
CM=line+cond+fsm+tgl+branch
DEFINES=${DEFINES:-"+define+FSDB +define+SAIF"}
SIM_ARGS=${SIM_ARGS:-"+ntests=1000 +seed=1"}

mkdir -p "$RPT"

do_compile() {
    echo ">> [1/3] Compiling ${DESIGN} ..."
    # Measure coverage only inside the design, not the testbench
    echo "+tree ${TOP}.dut" > "$RPT/cov_hier.cfg"
    /usr/bin/time -v -o "$RPT/compile_perf.txt" \
    vcs -full64 -sverilog -timescale=1ns/1ps \
        -debug_access+all -kdb \
        -cm "$CM" -cm_dir "$VDB" -cm_hier "$RPT/cov_hier.cfg" \
        $DEFINES \
        -f "$FLIST" -top "$TOP" -o "$SIMV" \
        +vcs+lic+wait -l "$RPT/compile.log"
}

do_sim() {
    echo ">> [2/3] Simulating ${DESIGN} ($SIM_ARGS) ..."
    /usr/bin/time -v -o "$RPT/sim_perf.txt" \
    ./"$SIMV" -cm "$CM" -cm_dir "$VDB" $SIM_ARGS -l "$RPT/sim.log"
    grep -E "TEST (PASSED|FAILED)" "$RPT/sim.log"
}

do_cov() {
    echo ">> [3/3] Generating the coverage report ..."
    urg -dir "$VDB" -report "$RPT/coverage" -format both
    echo "   Summary: $RPT/coverage/dashboard.txt"
}

do_perf_summary() {
    {
        echo "==== ${DESIGN}: performance and memory summary ===="
        for f in compile sim; do
            echo "--- ${f} ---"
            grep -E "Elapsed|Percent of CPU|User time|System time" \
                "$RPT/${f}_perf.txt"
            grep "Maximum resident" "$RPT/${f}_perf.txt"
        done
        echo "--- VCS run-time report ---"
        grep -E "CPU Time|Data structure size" "$RPT/sim.log" || true
    } | tee "$RPT/perf_summary.txt"
}

do_wave() {
    echo ">> Opening Verdi ..."
    verdi -sv -f "$FLIST" -top "$TOP" -ssf "${DESIGN}.fsdb" &
}

case "$STAGE" in
    compile) do_compile ;;
    sim)     do_sim; do_perf_summary ;;
    cov)     do_cov ;;
    wave)    do_wave ;;
    all)     do_compile; do_sim; do_cov; do_perf_summary ;;
    *)       echo "Unknown stage: $STAGE"; exit 1 ;;
esac
