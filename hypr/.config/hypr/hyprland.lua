-- Hyprland entry point.
-- Each require() runs in its own scope, so an error in one module
-- does not stop the others from loading.
-- Modules live in ./modules and load in this order.

require("modules.rice")
require("modules.monitors")
require("modules.env")
package.path = os.getenv("HOME") .. "/.config/rice/current/?.lua;" .. package.path
require("hypr.look")
require("hypr.animations")
require("modules.input")
require("modules.binds")
require("modules.desktop")
require("modules.rules")
require("modules.autostart")
