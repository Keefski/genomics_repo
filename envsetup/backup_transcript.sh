#!/usr/bin/env bash
# PreCompact safety net: copy the current session transcript to a timestamped backup
# before Claude Code compacts context. Invoked by .claude/settings.json.
# Claude Code passes a JSON payload on stdin containing "transcript_path".
set -euo pipefail

payload="$(cat)"
# Extract transcript_path without requiring jq (fall back to jq if present).
if command -v jq >/dev/null 2>&1; then
  transcript="$(printf '%s' "$payload" | jq -r '.transcript_path // empty')"
else
  transcript="$(printf '%s' "$payload" | sed -n 's/.*"transcript_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')"
fi

[ -z "${transcript:-}" ] && exit 0
[ -f "$transcript" ] || exit 0

backup_dir="$HOME/.claude/transcript-backups"
mkdir -p "$backup_dir"
stamp="$(date +%Y%m%d_%H%M%S)"
cp "$transcript" "$backup_dir/$(basename "$transcript" .jsonl)_${stamp}.jsonl"
exit 0
