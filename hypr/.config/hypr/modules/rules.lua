-- Window rules
-- https://wiki.hypr.land/configuring/core/rules/
-- Find a window's class with: hyprctl repl 'hl.get_active_window().class'

-- Ignore maximize requests from apps
hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})

-- Fix some dragging issues with XWayland
hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Small settings windows float instead of tiling
hl.window_rule({
    name  = "float-settings-panels",
    match = { class = "^(pavucontrol|org.pulseaudio.pavucontrol|blueman-manager|nm-connection-editor)$" },

    float = true,
})

-- Hyprland-run
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

hl.layer_rule({ match = { namespace = "^walker$" }, blur = true, ignore_alpha = 0 })
hl.layer_rule({ match = { namespace = "^walker$" }, no_anim = true })

-- Sound mixer, Bluetooth manager and network settings open centered at a
-- comfortable size (they already float, see the rule above)
hl.window_rule({
    name  = "settings-apps-size",
    match = { class = "^(pavucontrol|org.pulseaudio.pavucontrol|blueman-manager|nm-connection-editor)$" },

    center = true,
    size   = { "monitor_w*0.42", "monitor_h*0.6" },
})
