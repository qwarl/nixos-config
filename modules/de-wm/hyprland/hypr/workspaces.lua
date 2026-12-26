local mainMod = "SUPER"
local workspaceLabels = { "一", "二", "三", "四", "五", "六", "七", "八", "九", "十" }

for i, label in ipairs(workspaceLabels) do
	hl.workspace_rule({ workspace = tostring(i), persistent = true, default_name = label })
end

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace silent with mainMod + SHIFT + [0-9]
-- Move active window to a workspace and follow it with mainMod + SHIFT + [0-9]
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + ALT + " .. key, hl.dsp.window.move({ workspace = i, follow = false }))
	hl.bind(mainMod .. " + CTRL + " .. key, hl.dsp.window.move({ workspace = i }))
end
