-- Pull in the wezterm API
local wezterm = require("wezterm")
local act = wezterm.action
-- This will hold the configuration.
local config = wezterm.config_builder()

-- This is where you actually apply your config choices.

-- For example, changing the initial geometry for new windows:
config.initial_cols = 90
config.initial_rows = 20

-- or, changing the font size and color scheme.
config.font_size = 10
config.color_scheme = "AdventureTime"

config.window_background_opacity = 0.99
config.window_background_gradient = {
	orientation = "Vertical",
	colors = {
		"#22213F",
		"#29285F",
	},
}

--config.default_prog = { "/usr/bin/bash", "-1" }
config.default_prog = { "/usr/bin/zsh", "-1" }
config.clean_exit_codes = { 130, 127 }

config.keys = {
	{ key = "v", mods = "CTRL", action = act.PasteFrom("Clipboard") },
	{
		key = "v",
		mods = "CTRL",
		action = act.PasteFrom("PrimarySelection"),
	},
	--{ key = "c", mods = "CTRL", action = act.CopyTo("ClipboardAndPrimarySelection") },
	{
		key = "-",
		mods = "CTRL",
		action = act.ActivateTabRelative(-1),
	},
	{
		key = "=",
		mods = "CTRL",
		action = act.ActivateTabRelative(1),
	},
}
for i = 1, 8 do
	table.insert(config.keys, {
		key = tostring(i),
		mods = "CTRL",
		action = act.ActivateTab(i - 1),
	})
end
return config
