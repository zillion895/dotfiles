--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- Map autostarting applications to launch on their designated workspaces

hl.window_rule({
	name = "spotify-to-workspace-2",
	match = { class = "^(spotify)$" },
	workspace = "2",
})

hl.window_rule({
	name = "discord-to-workspace-1",
	match = { class = "^(discord)$" },
	workspace = "1",
})

hl.window_rule({
	-- Fix some dragging issues with XWayland
	name = "fix-xwayland-drags",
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

-- Hyprland-run windowrule
hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move = "20 monitor_h-120",
	float = true,
})

-- Keep the terminal square and borderless so Hyprland's decorations don't clip it
-- (foot's app-id is "foot")
hl.window_rule({
	name = "no-rounding-terminal",
	match = { class = "^(foot)$" },
	rounding = 3,
	border_size = 2,
})
