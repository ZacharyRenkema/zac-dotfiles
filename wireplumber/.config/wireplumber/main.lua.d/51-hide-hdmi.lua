-- Hide the laptop's three HDMI / DisplayPort sound outputs.
-- The sound card always lists them, even with no monitor plugged in, and
-- they cluttered the sound mixer and the notification panel.
-- To get sound through a monitor's speakers again, delete this file and
-- run: systemctl --user restart wireplumber
-- (WirePlumber 0.4 config format, the version Ubuntu 24.04 ships.)
table.insert(alsa_monitor.rules, {
  matches = {
    {
      { "node.name", "matches", "alsa_output.*HDMI*" },
    },
    {
      { "node.description", "matches", "*HDMI*" },
      { "media.class", "equals", "Audio/Sink" },
    },
  },
  apply_properties = {
    ["node.disabled"] = true,
  },
})
