-- Wi-Fi menu for Walker: walker -m menus:wifi
-- Opened by the network pill on the bar. Lists nearby networks from
-- NetworkManager, strongest first. Enter connects: saved and open networks
-- connect right away, new protected ones ask for the password in a terminal.
Name = "wifi"
NamePretty = "Wi-Fi"
Icon = "network-wireless"
Description = "Connect to a Wi-Fi network"
Action = "%VALUE%"
FixedOrder = true

local function lines(cmd)
    local out = {}
    local h = io.popen(cmd)
    if h then
        for line in h:lines() do
            table.insert(out, line)
        end
        h:close()
    end
    return out
end

-- nmcli -t escapes ":" as "\:" and "\" as "\\" inside fields
local function unescape(s)
    local plain = s:gsub("\\:", ":")
    plain = plain:gsub("\\\\", "\\")
    return plain
end

local function quote(s)
    local escaped = s:gsub("'", "'\\''")
    return "'" .. escaped .. "'"
end

local function signal_icon(signal)
    if signal >= 75 then return "network-wireless-signal-excellent-symbolic" end
    if signal >= 50 then return "network-wireless-signal-good-symbolic" end
    if signal >= 25 then return "network-wireless-signal-ok-symbolic" end
    return "network-wireless-signal-weak-symbolic"
end

local function notify_result(ssid)
    return " && notify-send -a Wi-Fi 'Connected' " .. quote(ssid)
        .. " || notify-send -a Wi-Fi 'Could not connect' " .. quote(ssid)
end

local function saved_networks()
    local saved = {}
    for _, line in ipairs(lines("nmcli -t -f NAME,TYPE connection show 2>/dev/null")) do
        local name, ctype = line:match("^(.*):([^:]+)$")
        if name and ctype == "802-11-wireless" then
            saved[unescape(name)] = true
        end
    end
    return saved
end

function GetEntries()
    local entries = {}
    local wifi_on = (lines("nmcli radio wifi 2>/dev/null")[1] or "") == "enabled"

    if not wifi_on then
        table.insert(entries, {
            Text = "Turn Wi-Fi on",
            Subtext = "Wi-Fi is off",
            Icon = "network-wireless-disabled-symbolic",
            Value = "nmcli radio wifi on",
        })
        return entries
    end

    local saved = saved_networks()
    local seen = {}
    local list = lines("nmcli -t -f IN-USE,SIGNAL,SECURITY,SSID device wifi list --rescan no 2>/dev/null")

    for _, line in ipairs(list) do
        local inuse, signal, security, ssid = line:match("^([^:]*):([^:]*):([^:]*):(.*)$")
        if ssid and ssid ~= "" then
            ssid = unescape(ssid)
            if not seen[ssid] then
                seen[ssid] = true
                local strength = tonumber(signal) or 0
                local secured = security ~= "" and security ~= "--"
                local details = strength .. "%"
                if secured then details = details .. "  " .. security end

                local entry = {
                    Text = ssid,
                    Icon = signal_icon(strength),
                }

                if inuse == "*" then
                    entry.Subtext = "Connected  " .. details
                    entry.Value = "nmcli connection down id " .. quote(ssid)
                        .. " && notify-send -a Wi-Fi 'Disconnected' " .. quote(ssid)
                elseif saved[ssid] or not secured then
                    entry.Subtext = (saved[ssid] and "Saved  " or "Open  ") .. details
                    entry.Value = "nmcli device wifi connect " .. quote(ssid) .. notify_result(ssid)
                else
                    entry.Subtext = details
                    entry.Value = "$HOME/.local/bin/kitty --title 'Wi-Fi password' sh -c "
                        .. quote("nmcli --ask device wifi connect " .. quote(ssid) .. notify_result(ssid))
                end

                table.insert(entries, entry)
            end
        end
    end

    table.insert(entries, {
        Text = "Scan again",
        Subtext = "Refresh the list (reopen this menu after a few seconds)",
        Icon = "view-refresh-symbolic",
        Value = "nmcli device wifi rescan",
    })
    table.insert(entries, {
        Text = "Turn Wi-Fi off",
        Icon = "network-wireless-disabled-symbolic",
        Value = "nmcli radio wifi off",
    })
    table.insert(entries, {
        Text = "Network settings",
        Subtext = "Advanced: saved networks, VPN, wired",
        Icon = "preferences-system-network",
        Value = "nm-connection-editor",
    })

    return entries
end
