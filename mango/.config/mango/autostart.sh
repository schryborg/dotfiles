#!/bin/bash

# if [ -n "$(ls -A /sys/class/backlight 2>/dev/null)" ]; then
#   waybar -c ~/.config/waybar/mango.jsonc >/dev/null 2>&1 &
# else
#   waybar -c ~/.config/waybar/mango-desktop.jsonc >/dev/null 2>&1 &
# fi

# mangobar -c ~/.config/mangobar/config.jsonc >/dev/null 2>&1 &
waybar -c ~/.config/waybar/mango-config.jsonc >/dev/null 2>&1 &
mako >/dev/null 2>&1 &
nextcloud >/dev/null 2>&1 &
nm-applet >/dev/null 2>&1 &
command -v steam >/dev/null 2>&1 && steam -silent >/dev/null 2>&1 &
command -v netbird-ui >/dev/null 2>&1 && /usr/bin/netbird-ui --daemon-addr unix:///var/run/netbird/main.sock >/dev/null 2>&1 &

# ---------- Wallpapers ----------
get_output() {
  wlr-randr --json | jq -r --arg model "$1" \
    '.[] | select(.model == $model) | .name'
}

MAIN=$(get_output "LG ULTRAGEAR+")
LEFT=$(get_output "M27Q")

swaybg -o "$MAIN" -i ~/repos/dotfiles/wallpapers/arch.png >/dev/null 2>&1 &
swaybg -o "$LEFT" -i ~/repos/dotfiles/wallpapers/arch-vertical.png -m fit >/dev/null 2>&1 &
swaybg -o eDP-1 -i ~/repos/dotfiles/wallpapers/arch.png >/dev/null 2>&1 &

# ----------- Permission authentication -----------
/usr/lib/polkit-kde-authentication-agent-1 >/dev/null 2>&1 &

swayidle -w \
	timeout 120 'mmsg dispatch sleep_monitor' \
		resume 'mmsg dispatch enable_monitor' 
