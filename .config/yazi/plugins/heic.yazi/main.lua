local M = {}

local function convert_heic(src, dst)
	return Command("sips")
		:arg("-s")
		:arg("format")
		:arg("png")
		:arg(src)
		:arg("--out")
		:arg(dst)
		:status()
end

function M:peek(job)
	local cache = ya.file_cache(job)
	if not cache then
		return
	end

	local cache_png = tostring(cache) .. ".png"

	if not fs.cha(Url(cache_png)) then
		convert_heic(tostring(job.file.url), cache_png)
	end

	ya.image_show(Url(cache_png), job.area)
end

function M:preload(job)
	local cache = ya.file_cache(job)
	if not cache then
		return 1
	end

	local cache_png = tostring(cache) .. ".png"
	if fs.cha(Url(cache_png)) then
		return 1
	end

	local status = convert_heic(tostring(job.file.url), cache_png)
	return (status and status.success) and 1 or 2
end

function M:seek() end

return M
