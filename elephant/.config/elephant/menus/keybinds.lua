-- Keybind cheat sheet for Walker: walker -m menus:keybinds (Super + /)
-- Reads ~/.config/hypr/keybinds.txt, so that file stays the one place to
-- list binds. Each line is "KEYS   description" with two or more spaces
-- between. Type to search by either part.
Name = "keybinds"
NamePretty = "Keybinds"
Icon = "input-keyboard"
Description = "Hyprland keyboard shortcuts"
FixedOrder = true

function GetEntries()
    local entries = {}
    local f = io.open(os.getenv("HOME") .. "/.config/hypr/keybinds.txt", "r")
    if not f then
        return entries
    end
    for line in f:lines() do
        local keys, desc = line:match("^%s*(.-)%s%s+(%S.-)%s*$")
        if keys and desc and keys ~= "" then
            table.insert(entries, { Text = desc, Subtext = keys, Value = keys })
        end
    end
    f:close()
    return entries
end
