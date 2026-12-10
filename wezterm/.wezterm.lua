local wezterm = require("wezterm")

local config = wezterm.config_builder()

config.font = wezterm.font_with_fallback({
  "JetBrains Mono",
  "Symbols Nerd Font Mono",
})

config.font_size = 14.0
config.color_scheme = "Catppuccin Mocha"

return config
