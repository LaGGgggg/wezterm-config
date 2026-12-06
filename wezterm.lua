local wezterm = require('wezterm')

local config = wezterm.config_builder()

config.harfbuzz_features = {'ss03', 'ss05'}

config.font_size = 9

config.font = wezterm.font_with_fallback {
  'Fira Code',
  'Symbols Nerd Font Mono',
}

config.default_prog = { 'pwsh.exe' }

config.hide_tab_bar_if_only_one_tab = true

config.mouse_bindings = {
  {
    event = { Down = { streak = 1, button = 'Right' } },
    mods = 'NONE',
    action = wezterm.action.PasteFrom('Clipboard'),
  },
}


return config
