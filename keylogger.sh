#!/bin/bash

# ==============================================================================
# Silent Typing Agent Script (No popups)
# ==============================================================================
#
# Simulates human-like typing of clipboard content into a user-selected window.
# Can be toggled on/off with the same keyboard shortcut.
#
# Dependencies: xdotool, xclip
# ==============================================================================

LOCK_FILE="/tmp/enhanced_typing_agent.lock"
MIN_DELAY_MS=80
MAX_DELAY_MS=200

# --- Toggle Mechanism & Lock File Management ---
if [[ -f "$LOCK_FILE" ]]; then
  rm -f "$LOCK_FILE"
  sleep 0.1
  exit 0
fi

touch "$LOCK_FILE"
trap_cleanup() {
  rm -f "$LOCK_FILE"
  exit "${1:-0}"
}
trap 'trap_cleanup $?' EXIT SIGINT SIGTERM

# --- Window Focus Selection ---
TARGET_WINDOW_ID=$(xdotool selectwindow)

if [[ -z "$TARGET_WINDOW_ID" || ! "$TARGET_WINDOW_ID" =~ ^[0-9]+$ ]]; then
  exit 1
fi

# --- Clipboard Handling ---
RAW_CLIPBOARD_CONTENT=$(xclip -o -selection clipboard 2>/dev/null)
XCLIP_EXIT_STATUS=$?

if [[ $XCLIP_EXIT_STATUS -ne 0 || -z "$RAW_CLIPBOARD_CONTENT" ]]; then
  exit 1
fi

CLIPBOARD_CONTENT=$(echo "$RAW_CLIPBOARD_CONTENT" | tr -cd '[:print:] \n')

if [[ -z "$CLIPBOARD_CONTENT" ]]; then
  exit 1
fi

# --- Main Typing Loop ---
min_s=$(awk "BEGIN {print $MIN_DELAY_MS/1000}")
max_s=$(awk "BEGIN {print $MAX_DELAY_MS/1000}")

for ((i=0; i<${#CLIPBOARD_CONTENT}; i++)); do
  if [[ ! -f "$LOCK_FILE" ]]; then
    exit 0
  fi

  char="${CLIPBOARD_CONTENT:$i:1}"
  current_delay_s=$(awk -v min="$min_s" -v max="$max_s" 'BEGIN{srand(); print min+rand()*(max-min)}')

  xdotool windowactivate --sync "$TARGET_WINDOW_ID"

  case "$char" in
    $'\n')
      xdotool key --clearmodifiers --window "$TARGET_WINDOW_ID" Return
      ;;
    *)
      xdotool type --clearmodifiers --window "$TARGET_WINDOW_ID" "$char"
      ;;
  esac

  sleep "$current_delay_s"
done

exit 0
