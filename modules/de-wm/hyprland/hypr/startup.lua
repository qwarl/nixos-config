local path = require("nix_paths")

local function start_and_close_on_open(command, class, delay_ms)
	delay_ms = delay_ms or 500
	local subscription
	local timeout

	subscription = hl.on("window.open", function(window)
		if window.class ~= class then
			return
		end

		subscription:remove()
		timeout:set_enabled(false)

		hl.timer(function()
			hl.dispatch(hl.dsp.window.close({ window = window }))
		end, { timeout = delay_ms, type = "oneshot" })
	end)

	timeout = hl.timer(function()
		subscription:remove()
	end, { timeout = 15000, type = "oneshot" })

	hl.exec_cmd(command)
end

hl.on("hyprland.start", function()
	hl.exec_cmd("dbus-update-activation-environment --systemd --all")
	hl.exec_cmd("systemctl --user import-environment PATH")
	hl.exec_cmd("gnome-keyring-daemon --start --components=secrets,ssh")
	hl.exec_cmd("fcitx5")
	hl.exec_cmd(path.polkit_agent)
	hl.exec_cmd("systemctl --user restart hyprland-session.target")
	start_and_close_on_open("Telegram", "org.telegram.desktop", 1000)
	-- hl.exec_cmd("qbittorrent")
	hl.exec_cmd("deluge")
	-- hl.exec_cmd("$FLAKE_PATH/modules/de-wm/hyprland/settings/scripts/close-app")
end)
