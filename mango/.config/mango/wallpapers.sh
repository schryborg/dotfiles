#!/bin/bash

get_output() {
  wlr-randr --json | jq -r --arg model "$1" \
    '.[] | select(.model == $model) | .name'
}

MAIN=$(get_output "LG ULTRAGEAR+")
LEFT=$(get_output "M27Q")

swaybg -o "$MAIN" -i ~/repos/dotfiles/wallpapers/arch.png
swaybg -o "$LEFT" -i ~/repos/dotfiles/wallpapers/arch-vertical.png -m fit
swaybg -o eDP-1 -i ~/repos/dotfiles/wallpapers/arch.png
