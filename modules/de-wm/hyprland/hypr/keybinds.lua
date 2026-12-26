---------------------
---- KEYBINDINGS ----
---------------------

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/
local save_location = os.getenv("HOME")
local mainMod = "SUPER"
local term = "wezterm"
local fileManager = "luciole"

hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(term))
hl.bind(mainMod .. " + CTRL + ALT + L", hl.dsp.exec_cmd("noctalia msg session lock"))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + O", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + N", hl.dsp.layout("togglesplit"))

-- Move focus with main + arrow keys
hl.bind(mainMod .. " + Left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + Down", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + Up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + Right", hl.dsp.focus({ direction = "right" }))

-- Move focus with main + vim keys
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))

-- Move window around workspaces using vim key
hl.bind(mainMod .. " + SHIFT + Left", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + Down", hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + Up", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + Right", hl.dsp.window.move({ direction = "right" }))

-- Move focus with main + vim keys
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "right" }))

-- Resize mode
hl.bind(mainMod .. " + R", hl.dsp.submap("resize"))
hl.define_submap("resize", function()
	hl.bind("Left", function()
		hl.dispatch(hl.dsp.window.resize({ x = -10, y = 0, relative = true }))
	end, { repeating = true })
	hl.bind("Down", function()
		hl.dispatch(hl.dsp.window.resize({ x = 0, y = 10, relative = true }))
	end, { repeating = true })
	hl.bind("Up", function()
		hl.dispatch(hl.dsp.window.resize({ x = 0, y = -10, relative = true }))
	end, { repeating = true })
	hl.bind("Right", function()
		hl.dispatch(hl.dsp.window.resize({ x = 10, y = 0, relative = true }))
	end, { repeating = true })

	hl.bind("H", function()
		hl.dispatch(hl.dsp.window.resize({ x = -10, y = 0, relative = true }))
	end, { repeating = true })
	hl.bind("J", function()
		hl.dispatch(hl.dsp.window.resize({ x = 0, y = 10, relative = true }))
	end, { repeating = true })
	hl.bind("K", function()
		hl.dispatch(hl.dsp.window.resize({ x = 0, y = -10, relative = true }))
	end, { repeating = true })
	hl.bind("L", function()
		hl.dispatch(hl.dsp.window.resize({ x = 10, y = 0, relative = true }))
	end, { repeating = true })

	hl.bind("catchall", hl.dsp.submap("reset"))
end)

-- Move float window
hl.bind(mainMod .. " + G", hl.dsp.submap("float"))
hl.define_submap("float", function()
	hl.bind("Left", function()
		hl.dispatch(hl.dsp.window.move({ x = -10, y = 0, relative = true }))
	end, { repeating = true })
	hl.bind("Down", function()
		hl.dispatch(hl.dsp.window.move({ x = 0, y = 10, relative = true }))
	end, { repeating = true })
	hl.bind("Up", function()
		hl.dispatch(hl.dsp.window.move({ x = 0, y = -10, relative = true }))
	end, { repeating = true })
	hl.bind("Right", function()
		hl.dispatch(hl.dsp.window.move({ x = 10, y = 0, relative = true }))
	end, { repeating = true })

	hl.bind("H", function()
		hl.dispatch(hl.dsp.window.move({ x = -10, y = 0, relative = true }))
	end, { repeating = true })
	hl.bind("J", function()
		hl.dispatch(hl.dsp.window.move({ x = 0, y = 10, relative = true }))
	end, { repeating = true })
	hl.bind("K", function()
		hl.dispatch(hl.dsp.window.move({ x = 0, y = -10, relative = true }))
	end, { repeating = true })
	hl.bind("L", function()
		hl.dispatch(hl.dsp.window.move({ x = 10, y = 0, relative = true }))
	end, { repeating = true })

	hl.bind("catchall", hl.dsp.submap("reset"))
end)

-- Settings window mode
hl.bind(mainMod .. " + M", hl.dsp.submap("settings"))
hl.define_submap("settings", function()
	hl.bind("F", hl.dsp.submap("mode"), { release = true })
	hl.define_submap("mode", function()
		hl.bind("L", function()
			hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
			hl.dispatch(hl.dsp.submap("reset"))
		end)
		hl.bind("1", function()
			hl.dispatch(hl.dsp.window.fullscreen({ mode = "fullscreen" }))
			hl.dispatch(hl.dsp.submap("reset"))
		end)
		hl.bind("2", function()
			hl.dispatch(hl.dsp.window.fullscreen({ mode = "maximized" }))
			hl.dispatch(hl.dsp.submap("reset"))
		end)
	end)
end)

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Change focus window
hl.bind("ALT + Tab", function()
	hl.dispatch(hl.dsp.window.cycle_next({ next = true }))
	hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top" }))
end)

-- Change focus workspaces
hl.bind(mainMod .. " + Tab", hl.dsp.focus({ workspace = "previous_per_monitor" }))

-- Toggle group (stacking) mode like i3
hl.bind(mainMod .. " + B", hl.dsp.group.toggle())
-- Change active window in group
hl.bind(mainMod .. " + ALT + L", hl.dsp.group.next())
hl.bind(mainMod .. " + ALT + H", hl.dsp.group.prev())
-- Move window in or out of group
-- hl.bind(" ALT + SHIFT + H", hl.dsp.group.move_window())

-- Use submap to open apps
hl.bind(mainMod .. " + A", hl.dsp.submap("apps"))
hl.define_submap("apps", function()
	hl.bind("B", hl.dsp.submap("browser"), { release = true })
	hl.define_submap("browser", function()
		hl.bind("F", function()
			hl.dispatch(hl.dsp.exec_cmd("floorp"))
			hl.dispatch(hl.dsp.submap("reset"))
		end)

		hl.bind("E", function()
			hl.dispatch(hl.dsp.exec_cmd("microsoft-edge"))
			hl.dispatch(hl.dsp.submap("reset"))
		end)
	end)

	hl.bind("E", function()
		hl.dispatch(hl.dsp.exec_cmd(fileManager))
		hl.dispatch(hl.dsp.submap("reset"))
	end)

	hl.bind("M", function()
		hl.dispatch(hl.dsp.exec_cmd("mpv --player-operation-mode=pseudo-gui"))
		hl.dispatch(hl.dsp.submap("reset"))
	end)

	hl.bind("Z", function()
		hl.dispatch(hl.dsp.exec_cmd("zeditor"))
		hl.dispatch(hl.dsp.submap("reset"))
	end)

	hl.bind("Q", function()
		hl.dispatch(hl.dsp.exec_cmd("qbittorrent"))
		hl.dispatch(hl.dsp.submap("reset"))
	end)

	hl.bind("catchall", hl.dsp.submap("reset"))
end)

hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("noctalia msg panel-toggle clipboard"))
hl.bind("ALT + Space", hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"))
hl.bind("Print", hl.dsp.exec_cmd("hyprshot -m active -m output --clipboard-only"))

-- binds?
-- hl.bind("SUPER_L + SHIFT_L + S", hl.dsp.exec_cmd("hyprshot -m region --clipboard-only"))
hl.bind(mainMod .. " + Shift_L + S", hl.dsp.exec_cmd("noctalia msg screenshot-region"))
-- hl.bind("SUPER_L + SHIFT_R + S", function() -- save region capture
-- 	local time_format = os.date("%d-%m-%Y_%H-%M-%S") .. ".png" -- run everytime trigger
-- 	hl.dsp.exec_cmd("hyprshot -m region -o " .. save_location .. " -f " .. time_format)
-- end)
hl.bind("SHIFT_R + Print", function() -- save current screen capture
	local time_format = os.date("%d-%m-%Y_%H-%M-%S") .. ".png" -- run everytime trigger
	hl.dsp.exec_cmd("hyprshot -m active -m output -o " .. save_location .. " -f " .. time_format)
end)
