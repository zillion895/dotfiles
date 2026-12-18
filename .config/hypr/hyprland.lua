package.path = os.getenv("HOME") .. "/.config/hypr/lua/?.lua;" .. package.path

local function safe_load(module_name)
	local success, err = pcall(require, module_name)
	if not success then
		os.execute(
			string.format("notify-send -u critical 'hyprland Config Error' 'failed to load %s\n%s'", module_name, err)
		)
		print("error loading module: " .. module_name .. "\n" .. tostring(err))
	end
end

safe_load("monitors")
safe_load("windows")
safe_load("lookfeel")
safe_load("input")
safe_load("keybinds")
safe_load("autostart")
