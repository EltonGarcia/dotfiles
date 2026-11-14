----------------
-- VARIABLES
----------------
local scripts = (os.getenv("XDG_CONFIG_HOME") or (os.getenv("HOME") .. "/.config")) .. "/hypr/scripts"

local terminal = "uwsm app -- ghostty"
local ide = "uwsm app -- code --password-store=gnome-libsecret"
local fileManager = "uwsm app -- nautilus"
local menu = 'rofi -show drun -run-command "uwsm app -- {cmd}"'
local browser = "uwsm app -- vivaldi --password-store=gnome-libsecret"
local passwordManager = "flatpak run com.bitwarden.desktop"
local notes = "uwsm app -- obsidian"

local mainMod = "SUPER"

----------------
-- ENVIRONMENT
----------------
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- NVIDIA-related environment variables from the old config were commented
-- out, so they are intentionally not enabled here.

----------------
-- MONITORS
----------------
-- These are taken from hyprmoncfg-monitors.conf. The generated monitor
-- configuration was loaded last in the old setup, so its monitor layout
-- takes precedence over the older connector-name entries in hyprland.conf.
hl.monitor({
	output = "desc:Dell Inc. DELL P2719H FS2ZC83",
	mode = "1920x1080@60.00",
	position = "2760x0",
	scale = 1,
	vrr = 0,
	sdr_min_luminance = 0.2,
	sdr_max_luminance = 80,
})

hl.monitor({
	output = "desc:GWD ARZOPA 000000000000",
	mode = "1920x1080@60.00",
	position = "2760x1080",
	scale = 1,
	vrr = 0,
	sdr_min_luminance = 0.2,
	sdr_max_luminance = 80,
})

hl.monitor({
	output = "desc:Najing CEC Panda FPD Technology CO. ltd 0x0036",
	mode = "1920x1080@120.03",
	position = "840x0",
	scale = 1,
	vrr = 0,
	sdr_min_luminance = 0.2,
	sdr_max_luminance = 80,
})

-- Workspace-to-monitor assignments from hyprmoncfg-monitors.conf.
local dell = "desc:Dell Inc. DELL P2719H FS2ZC83"
local arzopa = "desc:GWD ARZOPA 000000000000"
local laptop = "desc:Najing CEC Panda FPD Technology CO. ltd 0x0036"

for _, workspace in ipairs({ 1, 2, 3, 4 }) do
	hl.workspace_rule({ workspace = tostring(workspace), monitor = dell })
end

for _, workspace in ipairs({ 5, 6 }) do
	hl.workspace_rule({ workspace = tostring(workspace), monitor = arzopa })
end

hl.workspace_rule({ workspace = "7", monitor = laptop })

----------------
-- AUTOSTART
----------------
hl.on("hyprland.start", function()
	-- Keep the notification daemon and idle daemon startup behavior.
	hl.exec_cmd("uwsm app -- swaync")
	hl.exec_cmd("uwsm app -- hypridle")

	-- Launch applications on their former startup workspaces.
	-- exec_cmd rules are applied to the spawned process/window.
	hl.dispatch(hl.dsp.exec_cmd(terminal, { workspace = "1 silent" }))
	hl.dispatch(hl.dsp.exec_cmd(ide, { workspace = "2 silent" }))
	hl.dispatch(hl.dsp.exec_cmd(browser, { workspace = "3 silent" }))
	hl.dispatch(hl.dsp.exec_cmd(passwordManager, { workspace = "4 silent" }))
	hl.dispatch(hl.dsp.exec_cmd(notes, { workspace = "5 silent" }))
end)

----------------
-- LOOK AND FEEL
----------------
hl.config({
	general = {
		gaps_in = 5,
		gaps_out = 5,
		border_size = 2,
		col = {
			active_border = {
				colors = { "rgba(33ccffee)", "rgba(00ff99ee)" },
				angle = 45,
			},
			inactive_border = "rgba(595959aa)",
		},
		resize_on_border = true,
		allow_tearing = false,
		layout = "dwindle",
	},

	xwayland = {
		force_zero_scaling = true,
	},

	binds = {
		workspace_back_and_forth = true,
		allow_workspace_cycles = true,
		movefocus_cycles_fullscreen = true,
	},

	decoration = {
		rounding = 10,
		active_opacity = 1.0,
		inactive_opacity = 1.0,
		shadow = {
			enabled = false,
			range = 4,
			render_power = 3,
			color = "rgba(1a1a1aee)",
		},
		blur = {
			enabled = false,
			size = 3,
			passes = 1,
			vibrancy = 0.1696,
		},
	},

	animations = {
		enabled = false,
	},

	dwindle = {
		preserve_split = true,
	},

	master = {
		new_status = "master",
	},

	misc = {
		force_default_wallpaper = -1,
		disable_hyprland_logo = true,
	},

	input = {
		kb_layout = "us,us",
		kb_variant = "altgr-intl,intl",
		kb_model = "pc105",
		kb_options = "caps:super, grp:shift_caps_toggle",
		kb_rules = "",
		numlock_by_default = true,
		follow_mouse = 1,
		repeat_rate = 75,
		repeat_delay = 600,
		sensitivity = 0,
		touchpad = {
			natural_scroll = false,
		},
	},
})

----------------
-- INPUT DEVICES
----------------

hl.device({
	name = "at-translated-set-2-keyboard",
	kb_layout = "br,us,us,",
	kb_variant = "abnt2,altgr-intl,intl",
	kb_options = "caps:super, grp:shift_caps_toggle",
})

hl.device({
	name = "epic-mouse-v1",
	sensitivity = -0.5,
})

----------------
-- KEYBINDINGS
----------------

-- Applications and common actions
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + M", hl.dsp.exit())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + W", hl.dsp.layout("togglesplit"))

-- Input layout
hl.bind("SUPER + CTRL + K", hl.dsp.exec_cmd("hyprctl switchxkblayout current next"))

-- Screenshots
hl.bind("PRINT", hl.dsp.exec_cmd("hyprshot -m window"))
hl.bind("SHIFT + PRINT", hl.dsp.exec_cmd("hyprshot -m region"))

-- Screen lock
hl.bind("SUPER + CTRL + L", hl.dsp.exec_cmd("hyprlock"))

-- Move active workspace among monitors
hl.bind("SUPER + SHIFT + P", hl.dsp.exec_cmd("hyprctl dispatch movecurrentworkspacetomonitor +1"))

-- Monitor troubleshooting scripts
hl.bind("SUPER + F3", hl.dsp.exec_cmd(scripts .. "/monitor/screens-troubleshoot.sh"), { locked = true })
hl.bind("SUPER + F5", hl.dsp.exec_cmd(scripts .. "/monitor/screen-swap.sh"), { locked = true })

-- Focus with arrows
hl.bind(mainMod .. " + LEFT", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + DOWN", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + UP", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + RIGHT", hl.dsp.focus({ direction = "right" }))

-- Focus with vim keys
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))

-- Move windows with SUPER + SHIFT + arrows / vim keys
hl.bind("SUPER + SHIFT + LEFT", hl.dsp.window.move({ direction = "left" }))
hl.bind("SUPER + SHIFT + RIGHT", hl.dsp.window.move({ direction = "right" }))
hl.bind("SUPER + SHIFT + UP", hl.dsp.window.move({ direction = "up" }))
hl.bind("SUPER + SHIFT + DOWN", hl.dsp.window.move({ direction = "down" }))
hl.bind("SUPER + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind("SUPER + SHIFT + L", hl.dsp.window.move({ direction = "right" }))
hl.bind("SUPER + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind("SUPER + SHIFT + J", hl.dsp.window.move({ direction = "down" }))

-- Cycle windows with ALT + TAB
hl.bind("ALT + TAB", hl.dsp.window.cycle_next())

-- Workspaces 1-10 and moving windows to them
for i = 1, 10 do
	local key = i % 10
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Special workspace
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through workspaces
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Drag / resize with SUPER + mouse buttons
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Volume and media keys
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(scripts .. "/brightness/set.sh -i"), { locked = true, repeating = true })
hl.bind(
	"XF86MonBrightnessDown",
	hl.dsp.exec_cmd(scripts .. "/brightness/set.sh -d"),
	{ locked = true, repeating = true }
)
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- Combined modifier binds for SwayNC
hl.bind("Ctrl_L + Super_L + N", hl.dsp.exec_cmd("swaync-client --toggle-panel"))
hl.bind("Ctrl_L + Super_L + H", hl.dsp.exec_cmd("swaync-client --hide-all"))

----------------
-- WINDOW RULES
----------------

-- Existing rule: VS Code opens on workspace 2.
hl.window_rule({
	name = "vscode-workspace",
	match = { class = "^code$" },
	workspace = "2",
})

-- Ignore maximize requests from apps.
hl.window_rule({
	name = "suppress-maximize",
	match = { class = ".*" },
	suppress_event = "maximize",
})

-- Fix some dragging issues with XWayland.
hl.window_rule({
	name = "xwayland-empty-window-no-focus",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
	no_focus = true,
})

-- Set border colors for fullscreen windows.
hl.window_rule({
	name = "fullscreen-border-color",
	match = { fullscreen = true },
	border_color = {
		colors = { "rgba(00ff99ee)", "rgba(595959aa)" },
		angle = 45,
	},
})

-- Float Vivaldi file-picker windows.
for index, titlePattern in ipairs({ "Open File.*", "Open Files", "All Files" }) do
	hl.window_rule({
		name = "vivaldi-file-dialog-" .. index,
		match = { title = titlePattern },
		float = true,
	})
end
