#!/bin/bash

# macOS 27 dropped the Slack badge from lsappinfo; read it from the Dock's accessibility tree
# (needs Accessibility permission for sketchybar)
COUNT=$(osascript -e 'with timeout of 5 seconds
tell application "System Events" to tell process "Dock" to get value of attribute "AXStatusLabel" of UI element "Slack" of list 1
end timeout' 2>/dev/null)

if [ -z "$COUNT" ] || [ "$COUNT" = "missing value" ]; then
  DRAWING=off
else
  DRAWING=on
fi

sketchybar --set slack drawing=$DRAWING label="${COUNT}"
