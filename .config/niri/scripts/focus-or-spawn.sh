#!/bin/bash
APP_ID="$1"
EXECUTABLE="$2"

WINDOW_ID=$(niri msg --json windows \
  | jq -r --arg id "$APP_ID" '.[] | select(.app_id == $id) | .id' \
  | head -n1)

if [ -n "$WINDOW_ID" ]; then
    niri msg action focus-window --id "$WINDOW_ID"
else
    setsid "$EXECUTABLE" &
fi