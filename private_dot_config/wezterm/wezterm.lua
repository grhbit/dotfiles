local wezterm = require("wezterm")
local config = wezterm.config_builder()

config.font_size = 15.0
config.font = wezterm.font_with_fallback {
    { family = "Sarasa Term J" },
    "Symbols Nerd Font Mono",
}
config.initial_cols = 140
config.initial_rows = 40
config.cell_width = 0.85
config.line_height = 0.85
config.color_scheme = "GruvboxDark"
config.window_decorations = 'RESIZE | INTEGRATED_BUTTONS'
config.window_padding = {
    left = 8,
    right = 8,
    top = 8,
    bottom = 8,
}
config.max_fps = 120
config.use_resize_increments = true

if wezterm.target_triple == "x86_64-pc-windows-msvc" then
    config.default_prog = { "pwsh.exe", "-NoLogo" }
    config.window_decorations = "INTEGRATED_BUTTONS | RESIZE"
    config.use_fancy_tab_bar = true
    config.enable_tab_bar = true
    config.tab_bar_at_bottom = false
end

return config
