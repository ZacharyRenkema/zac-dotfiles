# Rice themes

Each folder in `themes/` is one complete look. `current` is a link to the
active one; `rice-theme` moves it (`rice-theme` alone lists the themes).
At login, `RICE_THEME` from the login screen entry picks the theme.
GNOME always gets `workstation`.

Apps find their look through `current`, so the path an app reads is a link:

| Theme file | Read by | Reached through |
| --- | --- | --- |
| `hypr/look.lua`, `hypr/animations.lua` | Hyprland | `hyprland.lua` |
| `waybar/style.css` | waybar | `~/.config/waybar/style.css` |
| `swaync/style.css` | SwayNC, also the volume and brightness popups | `~/.config/swaync/style.css` |
| `walker/style.css` | Walker | `~/.config/walker/themes/rice` |
| `kitty/theme.conf` | kitty (KARURA terminals add `karura.conf` on top) | `~/.config/kitty/current-theme.conf` |
| `gtk/gtk.css` | GTK3 apps: sound mixer, Bluetooth, network settings | `~/.config/gtk-3.0/gtk.css` |
| `starship/starship.toml` | the prompt | `~/.config/starship.toml` |
| `fastfetch/config.jsonc` | the terminal greeting | `~/.config/fastfetch/config.jsonc` |
| `wallpaper/wallpaper.conf` | `~/.local/bin/wallpaper` | read directly |

Editing the usual path (for example `~/.config/waybar/style.css`) edits
the active theme's copy.

Behavior stays shared and is not in here: keybinds, window rules,
monitors, autostart, scripts, waybar's `config.jsonc`, Walker's
`config.toml`, SwayNC's `config.json`, and the KARURA setup.

A new theme starts as a copy: `cp -r themes/workstation themes/<name>`.
