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
