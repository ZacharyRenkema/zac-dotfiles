-- Keyboard, mouse, touchpad, gestures
-- https://wiki.hypr.land/configuring/core/config-options/
-- Per-device config: https://wiki.hypr.land/configuring/core/devices/

hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        sensitivity = 0, -- -1.0 to 1.0, 0 means no modification

        touchpad = {
            natural_scroll = true,
        },
    },
})

-- 3-finger horizontal swipe switches workspaces
hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})
