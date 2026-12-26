hl.window_rule({
	name = "windowrule-1",
	match = {
		title = "Picture-in-Picture",
	},
	float = true,
	move = { 2043, 925 },
	size = { 476, 268 },
})

-- Edge pip
hl.window_rule({
	name = "windowrule-2",
	match = {
		title = "^(Picture in Picture)$",
	},
	float = true,
	move = { 2043, 925 },
	size = { 476, 268 },
})

-- Ignore maximize requests from apps. You'll probably like this.
hl.window_rule({
	name = "windownrule-3",
	suppress_event = "maximize",
	match = { class = ".*" },
})

-- Fix some dragging issues with XWayland
hl.window_rule({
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

-- Firefox history
hl.window_rule({
	name = "Firefox history",
	match = {
		class = "firefox",
		title = "Library",
	},
	float = true,
	size = { 1280, 720 },
})

-- Floorp assigns extension popup titles after creating the window, so use the
-- title event instead of a static title rule (initialTitle is "Ablaze Floorp").
local floorp_popup_windows = {}
local function float_floorp_popup(window)
	if window == nil or window.class ~= "floorp" then
		return
	end

	local title = window.title or ""
	local is_bitwarden = title:find("Bitwarden", 1, true) ~= nil
	local is_account_home = title:find("Account home", 1, true) ~= nil
	if not is_bitwarden and not is_account_home then
		return
	end

	if floorp_popup_windows[window.address] then
		return
	end
	floorp_popup_windows[window.address] = true

	hl.dispatch(hl.dsp.window.float({ action = "set", window = window }))
	hl.dispatch(hl.dsp.window.resize({ x = 500, y = 620, window = window }))

	local cursor = hl.get_cursor_pos()
	hl.dispatch(hl.dsp.window.move({ x = cursor.x, y = cursor.y, window = window }))
end

hl.on("window.title", float_floorp_popup)
-- Hyprland may reuse a window address after a popup is closed.
hl.on("window.close", function(window)
	if window ~= nil then
		floorp_popup_windows[window.address] = nil
	end
end)

-- Floorp can publish the final extension title shortly after window.open.
hl.on("window.open", function(window)
	if window == nil or window.class ~= "floorp" then
		return
	end

	hl.timer(function()
		float_floorp_popup(window)
	end, { timeout = 500, type = "oneshot" })
end)

-- Clipse clipboard history should open as a floating terminal under the cursor.
hl.window_rule({
	name = "clipse-floating",
	match = {
		class = "^clipse$",
	},
	float = true,
	move = { "cursor_x", "cursor_y" },
	size = { 720, 850 },
})
