#!/bin/sh
# Usage: screenshot.sh full | region
dir="$HOME/Screenshots"
mkdir -p "$dir"
file="$dir/$(date +%Y%m%d-%H%M%S).png"

case "$1" in
  full)
    output=$(swaymsg -t get_outputs | jq -r '.[] | select(.focused).name')
    grim -o "$output" "$file" || exit 1
    ;;
  region)
    geom=$(slurp) || exit 0   # exit quietly if you press Esc
    grim -g "$geom" "$file" || exit 1
    ;;
  *)
    echo "usage: $0 full|region" >&2
    exit 1
    ;;
esac

wl-copy -t image/png < "$file"
notify-send -a Screenshot -i "$file" "Screenshot saved" "Copied to clipboard and saved to $file"
