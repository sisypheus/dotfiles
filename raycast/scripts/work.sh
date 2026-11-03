#!/usr/bin/env bash
set -euo pipefail

# === CONFIG ===
DIR1="$HOME/work/hermes/endpoint"
DIR2="$HOME/work/hermes/services"
DIR3="$HOME/work/hermes/admin"

DIR4="$HOME/work/hermes/connection-tools"

if [ ! -d "$DIR1" ]; then
  echo "Warning: DIR1 '$DIR1' does not exist." >&2
fi
if [ ! -d "$DIR2" ]; then
  echo "Warning: DIR2 '$DIR2' does not exist." >&2
fi
if [ ! -d "$DIR3" ]; then
  echo "Warning: DIR3 '$DIR3' does not exist." >&2
fi
if [ ! -d "$DIR4" ]; then
  echo "Warning: DIR4 '$DIR4' does not exist." >&2
fi

# Open two VS Code windows (requires `code` CLI in PATH)
code -n "$DIR2" || true
code -n "$DIR3" || true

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

  tell current session of newWindow
    set rightSession to (split vertically with default profile)
  end tell

  tell rightSession
    write text "cd '$DIR3'; clear"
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
    write text "cd '$DIR4'; clear"
  end tell
end tell
APPLESCRIPT