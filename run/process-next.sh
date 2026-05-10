#!/usr/bin/env bash
# Process the next pending article in run/tasks.md by invoking Claude Code
# headlessly with permissions skipped.
#
# Usage: ./run/process-next.sh
#
# This calls `claude -p` once. To process all pending tasks, wrap this in a
# loop yourself (e.g. `while ./run/process-next.sh; do :; done`).

set -euo pipefail

# Find the repo root (directory containing this script's parent).
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

cd "${REPO_ROOT}"

claude -p "Execute the runbook in ./run/process_link.md. Read it carefully, then perform exactly one task end-to-end. Log every step." \
  --dangerously-skip-permissions
