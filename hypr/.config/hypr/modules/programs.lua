-- Programs used by binds and autostart.
-- Other modules load this with: local apps = require("modules.programs")
-- exec_cmd runs through sh -c, so $HOME expands.

return {
    terminal    = "$HOME/.local/bin/kitty",
    karuraTerm  = "$HOME/.local/bin/karura-term",
    fileManager = "nautilus",
    menu        = "$HOME/.local/bin/walker-open",
}
