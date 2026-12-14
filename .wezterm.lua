local wezterm = require 'wezterm'
local act = wezterm.action
local config = wezterm.config_builder()

config.default_prog = { 'pwsh.exe', '-NoLogo' }

-- plain tab bar, drawn like the terminal text. Tabs are clickable
-- config.use_fancy_tab_bar = false
-- config.hide_tab_bar_if_only_one_tab = true

-- closing only asks when something other than a shell is running in it, like a training run
config.keys = {
  { key = 't', mods = 'CTRL', action = act.SpawnTab 'CurrentPaneDomain' },
  { key = 'w', mods = 'CTRL', action = act.CloseCurrentTab { confirm = true } },
  { key = 'n', mods = 'CTRL', action = act.SpawnWindow },
}

config.initial_cols = 120
config.initial_rows = 30

return config
