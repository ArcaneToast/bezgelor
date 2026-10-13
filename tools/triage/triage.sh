#!/usr/bin/env bash
# List the untriaged player bug reports (beads labelled player-report) with their context,
# likely duplicates and the known guesses they touch. Reads, decides nothing.
#
#   tools/triage/triage.sh              untriaged only
#   tools/triage/triage.sh --all        every player-report bead
#
# Needs `br` on the PATH, the database (PostgreSQL on 5433) and the pinned Elixir
# (`eval "$(mise env -s bash)"`). Run `mix bezgelor.bugs.sync` first so new reports have beads.
# How to triage: docs/design/bug-reports.md, "What staff do with a bead".
set -euo pipefail
cd "$(dirname "$0")/../.."
exec mix bezgelor.bugs.triage "$@"
