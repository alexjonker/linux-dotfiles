#!/usr/bin/env bash
# Waybar power button: classic power menu as a rofi dmenu (theme: ~/.config/rofi/themes/power.rasi).
# Hover selects, one click runs (set in ~/.config/rofi/config.rasi). Clicking the button again closes it.
pkill -x rofi && exit 0

lock="$HOME/.config/gtklock/lock.sh"

choice=$(printf '%s\n' \
  $'\tLock' \
  $'\tLog out' \
  $'\tSuspend' \
  $'\tReboot' \
  $'\tShut down' |
  rofi -dmenu -i -no-custom -p "" -theme power -no-show-icons)

case "$choice" in
  *Lock)        "$lock" ;;
  *"Log out")   mmsg dispatch quit ;;
  *Suspend)     "$lock"; sleep 0.5; loginctl suspend ;;
  *Reboot)      loginctl reboot ;;
  *"Shut down") loginctl poweroff ;;
esac
