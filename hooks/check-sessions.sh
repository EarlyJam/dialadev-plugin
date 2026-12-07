#!/usr/bin/env bash
# Tells the AI tool to check Dial a Dev Sessions when a session starts, then at most once an hour.
# Claude Code (and Codex, VS Code) send hook_event_name and session_id; Antigravity sends hookEventName and conversationId.
here="$(dirname "$0")"
input="$(cat)"
field() { printf '%s' "$input" | sed -n "s/.*\"$1\"[[:space:]]*:[[:space:]]*\"\([^\"]*\)\".*/\1/p" | head -n 1; }
event="$(field hook_event_name)"
session="$(field session_id)"
if [ -z "$event" ]; then event="$(field hookEventName)"; session="$(field conversationId)"; antigravity=1; fi
session="$(printf '%s' "$session" | tr -cd 'A-Za-z0-9-')"
stamp="${TMPDIR:-/tmp}/dialadev-hook/$session"
now="$(date +%s)"
mkdir -p "$(dirname "$stamp")" 2>/dev/null

say() {
  text="$(awk 'BEGIN { ORS = "" } { gsub(/\\/, "\\\\"); gsub(/"/, "\\\""); if (NR > 1) print "\\n"; print }' "$here/$1")"
  if [ -n "$antigravity" ]; then
    printf '{"injectSteps":[{"systemMessage":{"systemMessage":"%s"}}]}\n' "$text"
  else
    printf '{"hookSpecificOutput":{"hookEventName":"%s","additionalContext":"%s"}}\n' "$event" "$text"
  fi
}

if [ "$event" = "SessionStart" ]; then
  [ -n "$session" ] && echo "$now" > "$stamp"
  say session-start.md
  exit 0
fi

[ -n "$session" ] || exit 0
last="$(tr -cd '0-9' 2>/dev/null < "$stamp")"
[ $((now - ${last:-0})) -ge 3600 ] || exit 0
echo "$now" > "$stamp"
say recheck.md
