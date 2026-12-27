-- GNOME-style desktop behavior:
-- tap Super for the app launcher, Alt+Tab, minimize, keybind cheat sheet.

local apps    = require("modules.programs")
local mainMod = "SUPER"

-- Tap Super on its own to open or close the app launcher, like GNOME.
-- release = true: only fires when Super is not part of a combo.
hl.bind("Super_L", hl.dsp.exec_cmd(apps.menu), { release = true })

-- Keybind cheat sheet: type to filter, Esc to close.
hl.bind(mainMod .. " + slash", hl.dsp.exec_cmd("$HOME/.local/bin/walker -m menus:keybinds"))

-- Alt+Tab cycles windows and brings the new one to the front.
hl.bind("ALT + Tab", function()
    hl.dispatch(hl.dsp.window.cycle_next())
    hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top" }))
end)

-- Minimize
-- Hyprland has no minimized state, so minimized windows are parked on a
-- hidden special workspace called "minimized".
local MINIMIZED = "minimized"

local function is_minimized(window)
    return window ~= nil
        and window.workspace ~= nil
        and window.workspace.special
        and string.find(window.workspace.name, MINIMIZED, 1, true) ~= nil
end

local function minimize(window)
    hl.dispatch(hl.dsp.window.move({ window = window, workspace = "special:" .. MINIMIZED, follow = false }))
end

local function restore(window)
    hl.dispatch(hl.dsp.window.move({ window = window, workspace = hl.get_active_workspace(), follow = true }))
end

-- Super+H: minimize the focused window. If it is in the minimized view,
-- put it back on the current workspace instead.
hl.bind(mainMod .. " + H", function()
    local window = hl.get_active_window()
    if not window then
        return
    end
    if is_minimized(window) then
        hl.dispatch(hl.dsp.workspace.toggle_special(MINIMIZED))
        restore(window)
    else
        minimize(window)
    end
end)

-- Super+Shift+H: show or hide the minimized windows.
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.workspace.toggle_special(MINIMIZED))

-- Make the minimize button in apps (Firefox, VS Code, Discord) work too.
hl.on("window.minimize", function(window, minimized)
    if minimized then
        minimize(window)
    elseif is_minimized(window) then
        restore(window)
    end
end)
