#!/bin/sh
# Power menu for the waybar power button.
# Lock only appears once hyprlock is installed.

options="Suspend
Log out
Reboot
Shut down"

if command -v hyprlock >/dev/null 2>&1; then
    options="Lock
$options"
fi

choice=$(printf '%s\n' "$options" | wofi --dmenu -i --prompt Power --width 240 --height 230)

case "$choice" in
    "Lock")      hyprlock ;;
    "Suspend")   systemctl suspend ;;
    "Log out")   hyprctl dispatch 'hl.dsp.exit()' ;;
    "Reboot")    systemctl reboot ;;
    "Shut down") systemctl poweroff ;;
esac
