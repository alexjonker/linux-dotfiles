#!/usr/bin/env bash
# Lock the screen with gtklock, over whatever wallpaper awww is showing right now.
# Used by: waybar power menu, mango Super+L, and the lid switch.
pgrep -x gtklock >/dev/null && exit 0          # already locked

wall=$(awww query 2>/dev/null | sed -n 's/.*currently displaying: image: //p' | head -n1)

if [[ -n $wall && -f $wall ]]; then
  exec gtklock -d -x "$HOME/.config/gtklock/layout.ui" -b "$wall" "$@"
else
  exec gtklock -d -x "$HOME/.config/gtklock/layout.ui" "$@"
fi
