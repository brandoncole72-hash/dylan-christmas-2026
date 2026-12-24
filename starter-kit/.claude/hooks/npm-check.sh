#!/usr/bin/env bash
# Stop hook: run `npm run check` when Claude finishes a round.
# Exit 2 sends the failure output back to Claude so it fixes the problem before stopping.
# If check already failed once in this stop cycle, report it and let Claude stop, to avoid loops.
set -u
input="$(cat)"
cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0

# Nothing to check if there is no check script.
if [ ! -f package.json ] || ! grep -q '"check"[[:space:]]*:' package.json; then
  exit 0
fi

out="$(npm run check 2>&1)"
status=$?
if [ $status -eq 0 ]; then
  exit 0
fi

if printf '%s' "$input" | grep -q '"stop_hook_active"[[:space:]]*:[[:space:]]*true'; then
  printf '%s\n' "npm run check is still failing after a retry. Tell Dylan it failed and paste the output; do not report the round as done." >&2
  exit 0
fi

{
  echo "npm run check failed (exit $status). Fix the failures before finishing this round:"
  printf '%s\n' "$out" | tail -n 60
} >&2
exit 2
