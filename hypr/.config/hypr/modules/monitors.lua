-- Monitors
-- https://wiki.hypr.land/configuring/core/monitors/
-- Run `hyprctl monitors` to see names, resolutions and the scale in use.

-- Built-in 2880x1800 panel. 1.5 matches the GNOME scale.
hl.monitor({
    output   = "eDP-1",
    mode     = "preferred",
    position = "0x0",
    scale    = "1.5",
})

-- Any other monitor: native resolution, placed right of the laptop,
-- scale picked from its pixel density. Give a monitor its own rule
-- above this one (by name from hyprctl monitors) to override.
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto-right",
    scale    = "auto",
})

-- Invisible monitor used by "screenrecord workspace". It only exists while
-- that recording runs, placed far off so the cursor can never reach it.
hl.monitor({
    output   = "REC-1",
    mode     = "1920x1080@60",
    position = "20000x0",
    scale    = "1",
})

-- Draw X11 (XWayland) apps at full resolution instead of stretching them
-- blurry. Apps scale themselves instead (RViz/Gazebo: see karura.zsh).
hl.config({ xwayland = { force_zero_scaling = true } })
