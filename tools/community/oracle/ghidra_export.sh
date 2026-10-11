#!/usr/bin/env bash
# 1. Rebuild message_table.csv from the binary (Python, seconds).
# 2. Label every message function in the Ghidra project and decompile it to $RE_ROOT/decomp/msgs/.
# Optional args: comma-separated absolute addresses to decompile as well, e.g.
#   ghidra_export.sh 0x14006c090,0x140331990,0x1403374e0,0x140336d60
# (read-bits helper, message dispatcher, arena allocator, reader slow path in 1.7.8.16042).
# Set NF_OPCODES to NexusForever's GameMessageOpcode.cs to get NexusForever names in the table.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
. "$HERE/env.sh"
export GHIDRA_HEADLESS_MAXMEM=${GHIDRA_HEADLESS_MAXMEM:-16G}
mkdir -p "$RE_ROOT/logs" "$RE_ROOT/decomp"
"$PY" -I "$HERE/extract_message_table.py" "$WS_EXE" "$RE_ROOT/message_table.csv" ${NF_OPCODES:+"$NF_OPCODES"}
"$GHIDRA_HOME/support/analyzeHeadless" "$RE_ROOT/project" WildStar -process WildStar64.exe -noanalysis \
  -scriptPath "$HERE" -postScript ExportMessages.java "$RE_ROOT/message_table.csv" "$RE_ROOT/decomp" "${1:-}" \
  -log "$RE_ROOT/logs/ghidra_export.log" -scriptlog "$RE_ROOT/logs/ghidra_export_script.log"
