#!/usr/bin/env bash
# Import and auto-analyse WildStar64.exe into a headless Ghidra project at $RE_ROOT/project.
# Only needed to decompile message functions; the oracle itself does not need Ghidra.
# Took about 3 minutes on a 20-thread desktop with 16 GB for Ghidra.
set -euo pipefail
. "$(dirname "$0")/env.sh"
export GHIDRA_HEADLESS_MAXMEM=${GHIDRA_HEADLESS_MAXMEM:-16G}
mkdir -p "$RE_ROOT/project" "$RE_ROOT/logs"
"$GHIDRA_HOME/support/analyzeHeadless" "$RE_ROOT/project" WildStar \
  -import "$WS_EXE" -overwrite \
  -analysisTimeoutPerFile 14400 \
  -log "$RE_ROOT/logs/ghidra_import.log" -scriptlog "$RE_ROOT/logs/ghidra_script.log"
