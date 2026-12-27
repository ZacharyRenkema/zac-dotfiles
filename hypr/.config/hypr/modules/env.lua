-- Session environment variables
-- https://wiki.hypr.land/configuring/core/environment-variables/
-- ROS and Qt variables stay in ~/.config/zsh/karura.zsh so they only
-- affect KARURA windows.

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- Hyprland is not started from a login shell, so ~/.local/bin is missing
-- from PATH. Walker needs it to find elephant.
local localBin = os.getenv("HOME") .. "/.local/bin"
local path = os.getenv("PATH") or ""
if not path:find(localBin, 1, true) then
    hl.env("PATH", localBin .. ":" .. path)
end
