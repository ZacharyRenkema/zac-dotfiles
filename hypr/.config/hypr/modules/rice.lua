-- Theme layer
-- Points ~/.config/rice/current at this session's theme before any look
-- file loads. The login entry sets RICE_THEME; without it the theme is
-- workstation. Only the first load of each login changes anything, so a
-- hyprctl reload keeps a theme you switched to by hand.

os.execute(os.getenv("HOME") .. "/.local/bin/rice-theme --boot")
