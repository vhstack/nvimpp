-- Vor init.lua geladen: sammelt Fehler und Deprecation-Hinweise für smoke.lua
_G.NVIMPP_TEST = { errors = {}, deprecations = {} }

local notify = vim.notify
vim.notify = function(msg, level, opts)
	if level == vim.log.levels.ERROR then
		table.insert(NVIMPP_TEST.errors, tostring(msg))
	end
	return notify(msg, level, opts)
end

local deprecate = vim.deprecate
vim.deprecate = function(name, alternative, version, plugin, backtrace)
	-- Verursacher: erstes Plugin-Verzeichnis im Aufruf-Stack
	local source = debug.traceback('', 2):match('/lazy/([^/]+)/')
		or debug.traceback('', 2):match('/nvim/(lua/[^:]+)') or '?'
	local entry = string.format('%s (ersetzt durch %s, entfällt in %s) — %s',
		name, tostring(alternative), tostring(version), source)
	if not vim.tbl_contains(NVIMPP_TEST.deprecations, entry) then
		table.insert(NVIMPP_TEST.deprecations, entry)
	end
	return deprecate(name, alternative, version, plugin, backtrace)
end

-- Szenarien nach VimEnter starten, wo z.B. mason-tool-installer erst loslegt
local smoke = vim.fn.fnamemodify(debug.getinfo(1, 'S').source:sub(2), ':h') .. '/smoke.lua'
vim.api.nvim_create_autocmd('VimEnter', {
	once = true,
	callback = function() vim.schedule(function() dofile(smoke) end) end,
})
