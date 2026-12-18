-------------------
---- INPUT ----
-------------------

hl.config({
	input = {
		kb_layout = "us,us,us",
		kb_variant = "colemak,colemak_dh, ",
		kb_model = "",
		kb_options = "",
		kb_rules = "",

		follow_mouse = 1,
		sensitivity = 0.5, -- -1.0 - 1.0, 0 means no modification.

		touchpad = {
			natural_scroll = true,
		},
	},
})

-- =====================================================================
-- COLEMAK KEYBOARD LAYOUT - SEPARATE FROM ALL OTHER CONFIG
-- Edit this file to change the keyboard layout / variant.
-- This setting is independent and will not be touched by the
-- other config modules.
-- =====================================================================

-- kb_layout = "us"
-- kb_variant = "colemak"

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

-- Example per-device config
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Devices/ for more
hl.device({
	name = "epic-mouse-v1",
	sensitivity = -0.5,
})
