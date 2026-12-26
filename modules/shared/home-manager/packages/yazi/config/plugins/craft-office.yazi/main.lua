local M = {}

local function is_sheet(job)
	local ext = job.file.name:lower():match("%.([^%.]+)$")
	return ext == "xls" or ext == "xlsx" or ext == "xlsm" or ext == "xlsb" or ext == "ods"
end

local function run(command, args)
	return Command(command):arg(args):stdin(Command.NULL):stdout(Command.PIPED):stderr(Command.PIPED):output()
end

function M:preload(job)
	local cache = ya.file_cache(job)
	if not cache or fs.cha(cache) then
		return true
	end

	local page = job.skip + 1
	local input = tostring(job.file.url)
	if is_sheet(job) then
		-- Reuse the exported PDF across pages of the same workbook.
		local pdf = tostring(ya.file_cache({ file = job.file, skip = 0 })) .. ".craft.pdf"
		if not fs.cha(Url(pdf)) then
			local result, err = run("gridcraft-cli", { "convert", input, pdf })
			if not result or not result.status.success then
				return false, Err("GridCraft: %s", result and result.stderr or tostring(err))
			end
		end
		local result, err = run("pdftoppm", { "-f", page, "-l", page, "-singlefile", "-png", pdf })
		if not result or not result.status.success then
			return false, Err("pdftoppm: %s", result and result.stderr or tostring(err))
		end
		return fs.write(cache, result.stdout)
	end

	local png = tostring(cache) .. ".craft.png"
	local result, err = run("wordcraft-cli", { "render", input, png, "--page", page })
	if not result or not result.status.success then
		return false, Err("WordCraft: %s", result and result.stderr or tostring(err))
	end
	local file = io.open(png, "rb")
	if not file then
		return false, Err("WordCraft did not create the preview image")
	end
	local data = file:read("*a")
	file:close()
	os.remove(png)
	return fs.write(cache, data)
end

function M:peek(job)
	local cache = ya.file_cache(job)
	if not cache then
		return
	end
	local ok, err = self:preload(job)
	if not ok or err then
		ya.preview_widget(job, { ui.Text(tostring(err or "Preview failed")):area(job.area) })
		return
	end
	ya.image_show(cache, job.area)
end

function M:seek(job)
	local hovered = cx.active.current.hovered
	if hovered and hovered.url == job.file.url then
		local step = math.max(-1, math.min(1, job.units))
		ya.emit("peek", { math.max(0, cx.active.preview.skip + step), only_if = job.file.url })
	end
end

return M
