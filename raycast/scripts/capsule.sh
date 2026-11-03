#!/usr/bin/env bash
set -euo pipefail

# === CONFIG ===
DIR1="$HOME/misc/capsule/frontend"
DIR2="$HOME/misc/capsule/backend"
DIR3="$HOME/misc/capsule/infra"

if [ ! -d "$DIR1" ]; then
  echo "Warning: DIR1 '$DIR1' does not exist." >&2
fi
if [ ! -d "$DIR2" ]; then
  echo "Warning: DIR2 '$DIR2' does not exist." >&2
fi
if [ ! -d "$DIR3" ]; then
  echo "Warning: DIR3 '$DIR3' does not exist." >&2
fi

# Open two VS Code windows (requires `code` CLI in PATH)
code -n "$DIR1" || true
code -n "$DIR2" || true

osascript - <<APPLESCRIPT
tell application "iTerm2"
  activate
  try
    set newWindow to (create window with default profile)
  on error
    set newWindow to current window
  end try

  tell current session of newWindow
    write text "cd '$DIR1'; clear"
  end tell

  tell current session of newWindow
    set rightSession to (split vertically with default profile)
  end tell

  tell rightSession
    write text "cd '$DIR2'; clear"
  end tell
end tell
APPLESCRIPT

osascript - <<APPLESCRIPT
tell application "iTerm2"
  activate
  try
    set newWindow to (create window with default profile)
  on error
    set newWindow to current window
  end try

  tell current session of newWindow
    write text "cd '$DIR3'; clear"
  end tell
end tell
APPLESCRIPT