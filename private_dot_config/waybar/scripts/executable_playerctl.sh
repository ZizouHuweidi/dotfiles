#!/bin/sh

playerctl_cmd="playerctl --ignore-player=vivaldi"

status=$($playerctl_cmd status 2>/dev/null) || exit 0
[ "$status" = "Playing" ] || [ "$status" = "Paused" ] || exit 0
title=$($playerctl_cmd metadata --format '{{title}}' 2>/dev/null) || exit 0
artist=$($playerctl_cmd metadata --format '{{artist}}' 2>/dev/null)
player=$($playerctl_cmd metadata --format '{{playerName}}' 2>/dev/null)

if [ -n "$artist" ]; then
  tooltip="$player: $artist - $title"
else
  tooltip="$player: $title"
fi

jq -cn \
  --arg title "$title" \
  --arg tooltip "$tooltip" \
  --arg alt "$status" \
  '($title | if length > 30 then .[:29] + "…" else . end) as $text
   | {text: $text, tooltip: $tooltip, alt: $alt}'
