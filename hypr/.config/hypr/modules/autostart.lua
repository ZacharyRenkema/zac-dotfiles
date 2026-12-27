-- Autostart
-- https://wiki.hypr.land/configuring/core/autostart/
-- Runs once when Hyprland starts, not on config reload.

hl.on("hyprland.start", function()
    -- Backup for modules/rice.lua, does nothing if the theme is already set
    hl.exec_cmd("$HOME/.local/bin/rice-theme --boot")
    hl.exec_cmd("waybar")
    hl.exec_cmd("$HOME/.local/bin/elephant")
    hl.exec_cmd("sleep 1 && $HOME/.local/bin/walker --gapplication-service")
    hl.exec_cmd("$HOME/.local/bin/wallpaper")
    hl.exec_cmd("swaync")
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("blueman-applet")
end)

-- Restart the wallpaper when a monitor is plugged in or removed
hl.on("monitor.added", function() hl.exec_cmd("$HOME/.local/bin/wallpaper") end)
hl.on("monitor.removed", function() hl.exec_cmd("$HOME/.local/bin/wallpaper") end)
