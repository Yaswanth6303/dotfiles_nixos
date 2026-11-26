-- Pull in the wezterm API
local wezterm = require("wezterm")

-- Build configuration
local config = wezterm.config_builder()

config.color_scheme = "Catppuccin Mocha"

-- 🖋 Font and Appearance
config.font = wezterm.font("JetBrains Mono")
config.font_size = 19
config.line_height = 1.0
config.cell_width = 1.0

-- 🪟 Window styling
config.enable_tab_bar = false
-- config.window_decorations = "RESIZE"
-- config.window_background_opacity = 0.9
-- config.macos_window_background_blur = 15

-- Return configuration
return config
