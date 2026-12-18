---------------------
---- AUTOSTART ----
---------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
-- hl.on("hyprland.start", function()
-- 	hl.exec_cmd(terminal)
-- 	hl.exec_cmd("nm-applet")
-- 	hl.exec_cmd("waybar & hyprpaper & firefox")
-- end)

hl.on("hyprland.start", function()
	hl.exec_cmd("noctalia")
	hl.exec_cmd("spotify-launcher")
	hl.exec_cmd("zen")
	hl.exec_cmd("discord")
	hl.exec_cmd("systemctl --user start hyprpolkitagent")
	hl.exec_cmd("flatpak run de.berny23.virtual_surround_mananger")
	--   hl.exec_cmd(terminal)
	--   hl.exec_cmd("nm-applet")
	--   hl.exec_cmd("waybar & hyprpaper & firefox")
end)
