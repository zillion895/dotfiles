---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Set programs that you use
local terminal = "foot"
local fileManager = "foot yazi"
local menu = "noctalia msg panel-toggle launcher "

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more

-- 1. Applications
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal), { description = "Open terminal" })
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd(fileManager), { description = "Open file manager" })
hl.bind("SUPER + SUPER_L", hl.dsp.exec_cmd(menu), { description = "Open app launcher", release = true })

-- 2. Window Management
local closeWindowBind = hl.bind(mainMod .. " + C", hl.dsp.window.close(), { description = "Close active window" })
-- closeWindowBind:set_enabled(false)
hl.bind(
	mainMod .. " + M",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"),
	{ description = "Power menu / exit Hyprland" }
)
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }), { description = "Toggle floating" })
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo(), { description = "Toggle pseudotiling" })
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"), { description = "Toggle split direction (dwindle only)" })

-- 3. Focus
-- hnei = Colemak home-row arrows (physical h j k l on QWERTY)
--   h = left, n = down, e = up, i = right
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }), { description = "Move focus left" })
hl.bind(mainMod .. " + N", hl.dsp.focus({ direction = "down" }), { description = "Move focus down" })
hl.bind(mainMod .. " + E", hl.dsp.focus({ direction = "up" }), { description = "Move focus up" })
hl.bind(mainMod .. " + I", hl.dsp.focus({ direction = "right" }), { description = "Move focus right" })

hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "l" }), { description = "Move window left" })
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.window.move({ direction = "d" }), { description = "Move window down" })
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.window.move({ direction = "u" }), { description = "Move window up" })
hl.bind(mainMod .. " + SHIFT + I", hl.dsp.window.move({ direction = "r" }), { description = "Move window right" })

-- 4. Workspaces
-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
--#region

-- =================================================================
-- LEFT HAND: LAPTOP MONITOR (eDP-1) -> Workspaces 1 to 5
-- =================================================================

-- Switch to Workspace (ALT + Key)
hl.bind("ALT + A", hl.dsp.focus({ workspace = "1" }), { locked = true, description = "change to workspace 1" })
hl.bind("ALT + R", hl.dsp.focus({ workspace = "2" }), { locked = true, description = "change to workspace 2" })
hl.bind("ALT + S", hl.dsp.focus({ workspace = "3" }), { locked = true, description = "change to workspace 3" })
hl.bind("ALT + T", hl.dsp.focus({ workspace = "4" }), { locked = true, description = "change to workspace 4" })
hl.bind("ALT + D", hl.dsp.focus({ workspace = "5" }), { locked = true, description = "change to workspace 5" })

-- Move Window to Workspace (ALT + SHIFT + Key)
hl.bind(
	"ALT + SHIFT + A",
	hl.dsp.window.move({ workspace = "1" }),
	{ locked = true, description = "move active to workspace 1" }
)
hl.bind(
	"ALT + SHIFT + R",
	hl.dsp.window.move({ workspace = "2" }),
	{ locked = true, description = "move active to workspace 2" }
)
hl.bind(
	"ALT + SHIFT + S",
	hl.dsp.window.move({ workspace = "3" }),
	{ locked = true, description = "move active to workspace 3" }
)
hl.bind(
	"ALT + SHIFT + T",
	hl.dsp.window.move({ workspace = "4" }),
	{ locked = true, description = "move active to workspace 4" }
)
hl.bind(
	"ALT + SHIFT + D",
	hl.dsp.window.move({ workspace = "5" }),
	{ locked = true, description = "move active to workspace 5" }
)

---------------------------------------------------------------------
---- RIGHT HAND: EXTERNAL MONITOR (DP-2) -> Workspaces 6 to 10
---------------------------------------------------------------------

-- Switch to Workspace (ALT + Key)
hl.bind("ALT + N", hl.dsp.focus({ workspace = "7" }), { locked = true, description = "change to workspace 7" })
hl.bind("ALT + E", hl.dsp.focus({ workspace = "8" }), { locked = true, description = "change to workspace 8" })
hl.bind("ALT + I", hl.dsp.focus({ workspace = "9" }), { locked = true, description = "change to workspace 9" })
hl.bind("ALT + O", hl.dsp.focus({ workspace = "10" }), { locked = true, description = "change to workspace 10" })
hl.bind("ALT + H", hl.dsp.focus({ workspace = "6" }), { locked = true, description = "change to workspace 6" })
-- Move Window to Workspace (ALT + SHIFT + Key)
hl.bind(
	"ALT + SHIFT + H",
	hl.dsp.window.move({ workspace = "6" }),
	{ locked = true, description = "move active to workspace 6" }
)
hl.bind(
	"ALT + SHIFT + N",
	hl.dsp.window.move({ workspace = "7" }),
	{ locked = true, description = "move active to workspace 7" }
)
hl.bind(
	"ALT + SHIFT + E",
	hl.dsp.window.move({ workspace = "8" }),
	{ locked = true, description = "move active to workspace 8" }
)
hl.bind(
	"ALT + SHIFT + I",
	hl.dsp.window.move({ workspace = "9" }),
	{ locked = true, description = "move active to workspace 9" }
)
hl.bind(
	"ALT + SHIFT + O",
	hl.dsp.window.move({ workspace = "10" }),
	{ locked = true, description = "move active to workspace 10" }
)

hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"), { description = "Toggle scratchpad" })
hl.bind(
	"ALT + SHIFT + S",
	hl.dsp.window.move({ workspace = "special:magic" }),
	{ description = "Move window to scratchpad" }
)

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }), { description = "Next workspace" })
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }), { description = "Previous workspace" })

-- 5. Mouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true, description = "Move window with mouse" })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true, description = "Resize window with mouse" })

-- Click side mouse buttons to flip forward or backward through your workspaces

-- 6. Media & Brightness
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true, description = "Volume up" }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true, description = "Volume down" }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true, description = "Mute audio" }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true, description = "Mute microphone" }
)
hl.bind(
	"XF86MonBrightnessUp",
	hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),
	{ locked = true, repeating = true, description = "Brightness up" }
)
hl.bind(
	"XF86MonBrightnessDown",
	hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),
	{ locked = true, repeating = true, description = "Brightness down" }
)

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true, description = "Next track" })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true, description = "Play/pause media" })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true, description = "Play/pause media" })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true, description = "Previous track" })

-----------------------------------------------
--        session management
-----------------------------------------------
hl.bind(mainMod .. "+ SHIFT + Q", hl.dsp.exec_cmd("systemctl poweroff"))
hl.bind(mainMod .. "+ SHIFT + S", hl.dsp.exec_cmd("systemctl suspend"))
