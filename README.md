# linux-dotfiles

My Wayland desktop setup, built on mangowm

## Software

| Purpose | Package |
| --- | --- |
| Compositor | `mangowc` (provides `mmsg`) |
| Bar | `waybar` |
| Notifications | `swaync` |
| Launcher / power menu | `rofi` (Wayland build) |
| Terminal | `foot` |
| Wallpaper | `awww` |
| Autostart | `dex` |
| Lock screen | `gtklock` |
| File manager | `thunar` |
| Browser | `waterfox` |
| Screenshots | `grim`, `slurp`, `wayfreeze`, `wl-clipboard` |
| Audio / media | `wireplumber` (`wpctl`), `playerctl` |
| Network / Bluetooth | `networkmanager` (`nmtui`), `blueman` |
| Fonts | Less Perfect DOS VGA, Symbols Nerd Font |

## Themes

| What | Theme |
| --- | --- |
| Icons | **[Chicago95 Tux](https://github.com/grassmunk/Chicago95)** |
| Cursor | **[Chicago95 Animated Hourglass](https://github.com/grassmunk/Chicago95)** |
| Font | **[Less Perfect DOS VGA](https://laemeur.sdf.org/fonts/) Regular, size 11** |

Apply them with `nwg-look` (or `gsettings`):

```sh
gsettings set org.gnome.desktop.interface icon-theme   'Chicago95-tux'
gsettings set org.gnome.desktop.interface cursor-theme 'Chicago95_Animated_Hourglass_Cursors'
gsettings set org.gnome.desktop.interface font-name    'Less Perfect DOS VGA 11'
```
