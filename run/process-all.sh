#!/usr/bin/env bash
# Process pending articles in run/tasks.md until none remain (or --max reached).
#
# Usage:
#   ./run/process-all.sh           # process all pending tasks
#   ./run/process-all.sh --max 3   # at most 3 articles (useful for testing)
#
# Calls ./run/process-next.sh once per pending task. Each invocation is a
# fresh `claude -p` session — no context carryover between articles.
#
# Safety: if the topmost pending task is unchanged after an invocation
# (i.e., the agent failed to flip its checkbox), the loop aborts so it
# doesn't spin forever on the same task. Inspect run/log.md to debug.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
cd "${REPO_ROOT}"

MAX=0
if [[ "${1:-}" == "--max" ]]; then
  MAX="${2:?--max requires a number}"
fi

iter=0
prev_top=""

while :; do
  curr_top="$(grep -m 1 '^- \[ \]' run/tasks.md || true)"
  if [[ -z "$curr_top" ]]; then
    echo "All tasks complete."
    break
  fi

  iter=$((iter + 1))
  if (( MAX > 0 )) && (( iter > MAX )); then
    echo "Reached --max ${MAX}. Stopping."
    break
  fi

  if [[ "$curr_top" == "$prev_top" ]]; then
    echo "ERROR: no progress on: ${curr_top}" >&2
    echo "Last invocation did not flip the checkbox. Inspect run/log.md." >&2
    exit 1
  fi
  prev_top="$curr_top"

  remaining="$(grep -c '^- \[ \]' run/tasks.md)"
  echo "==> [iter ${iter}] ${remaining} pending | ${curr_top}"

  ./run/process-next.sh
done
