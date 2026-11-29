-- Rauchtest-Szenarien; Exit-Code 1, sobald etwas auffällt
local T = _G.NVIMPP_TEST
local scenario = os.getenv('NVIMPP_SCENARIO') or ''

local function check(cond, msg)
	if not cond then table.insert(T.errors, msg) end
end

local function wait(ms, cond)
	return vim.wait(ms, cond or function() return false end, 50)
end

local function buffer_text()
	return table.concat(vim.api.nvim_buf_get_lines(0, 0, -1, false), '\n')
end

local scenarios = {}

-- Erster Start: nvimpp muss die Parser selbst bauen (0.11+: CLI über Mason)
function scenarios.install()
	local parsers = { 'c', 'cpp', 'lua', 'python', 'vim', 'vimdoc' }
	-- Im Installationsverzeichnis prüfen: rtp-Suche cached, Neovim bringt c/lua/vim/vimdoc mit
	local dir = vim.fn.has('nvim-0.11') == 1
		and require('nvim-treesitter.config').get_install_dir('parser')
		or require('nvim-treesitter.configs').get_parser_install_dir()
	local function missing()
		return vim.tbl_filter(function(lang)
			return vim.fn.filereadable(dir .. '/' .. lang .. '.so') == 0
		end, parsers)
	end
	check(wait(300000, function() return #missing() == 0 end),
		'Treesitter-Parser fehlen nach dem ersten Start: ' .. table.concat(missing(), ', '))
end

-- Start ohne Datei: Dashboard, auch nach Verkleinern des Fensters
function scenarios.dashboard()
	check(wait(3000, function() return vim.bo.filetype == 'dashboard' end),
		'Dashboard erscheint nicht beim Start ohne Datei')
	local text = buffer_text()
	check(text:find('███╗', 1, true), 'Dashboard: großes Logo fehlt')
	check(text:match('v%d+%.%d+%.%d+'), 'Dashboard: Version unter dem Logo fehlt')
	check(text:match('%d+ ms  ·  %d+ / %d+ plugins  ·  vhstack%.github%.io'), 'Dashboard: Footer-Format stimmt nicht')
	check(text:find('Quit', 1, true), 'Dashboard: Eintrag Quit fehlt')

	-- Eigene Färbung (++, Schatten) setzt dashboard.lua erst bei DashboardLoaded
	local ns = vim.api.nvim_get_namespaces().vh_dashboard
	wait(2000, function() return ns and #vim.api.nvim_buf_get_extmarks(0, ns, 0, -1, {}) > 0 end)
	local groups, virt = {}, {}
	for _, m in ipairs(vim.api.nvim_buf_get_extmarks(0, -1, 0, -1, { details = true })) do
		if m[4].hl_group then groups[m[4].hl_group] = true end
		for _, chunk in ipairs(m[4].virt_text or {}) do table.insert(virt, chunk[1]) end
	end
	check(groups.VhAccent, 'Dashboard: ++ nicht eingefärbt')
	check(groups.VhShadow, 'Dashboard: Schatten nicht eingefärbt')
	check(table.concat(virt, ' '):find('SPC q', 1, true), 'Dashboard: Kürzel SPC q fehlt')
	for _, d in ipairs(T.deprecations) do
		check(not d:find('dashboard-nvim', 1, true), 'Dashboard: veraltete API — ' .. d)
	end

	vim.o.columns = 40
	vim.cmd('doautocmd VimResized')
	wait(500)
	check(buffer_text():find('█▄ █', 1, true), 'Dashboard: kompaktes Logo fehlt bei 40 Spalten')
end

-- C++-Datei in einem Git-Repo: gitsigns, Treesitter, LSP, Tippen, Speichern
function scenarios.cpp()
	local buf = vim.api.nvim_get_current_buf()
	check(vim.bo.filetype == 'cpp', 'Dateityp cpp nicht erkannt')

	check(vim.g.is_git_enabled, 'Git-Repo nicht erkannt')
	if vim.g.is_git_enabled then
		check(wait(5000, function() return vim.b[buf].gitsigns_status_dict ~= nil end),
			'gitsigns hängt sich nicht an den Buffer')
	end

	check(wait(3000, function() return vim.treesitter.highlighter.active[buf] ~= nil end),
		'Treesitter-Highlighting nicht aktiv')

	if vim.fn.executable('clangd') == 1 then
		local get_clients = vim.lsp.get_clients or vim.lsp.get_active_clients
		check(wait(15000, function() return #get_clients({ bufnr = buf, name = 'clangd' }) > 0 end),
			'clangd hängt sich nicht an den Buffer')
	end

	-- Tippen löst InsertEnter aus und lädt Completion, Autopairs usw.
	local keys = vim.api.nvim_replace_termcodes('oint x = (1);<Esc>', true, false, true)
	vim.api.nvim_feedkeys(keys, 'x', false)
	vim.cmd('write')

	-- Alle noch nicht geladenen Plugins laden, damit auch deren Konfiguration läuft
	local lazy = require('lazy')
	local pending = {}
	for _, plugin in ipairs(lazy.plugins()) do
		if not plugin._.loaded then table.insert(pending, plugin.name) end
	end
	lazy.load({ plugins = pending })
end

-- Neovim < 0.10: nur der Hinweis, keine Plugins und keine Fehler
function scenarios.tooold()
	local messages = vim.api.nvim_exec2('messages', { output = true }).output
	check(messages:find('nvimpp requires Neovim >= 0.10', 1, true), 'Hinweis auf Mindestversion fehlt')
	check(package.loaded['lazy'] == nil, 'Plugins wurden trotz zu alter Version geladen')
end

-- Headless fehlt UIEnter, auf das z.B. das Dashboard wartet
if #vim.api.nvim_list_uis() == 0 then
	vim.api.nvim_exec_autocmds('UIEnter', {})
end

local run = scenarios[scenario]
check(run ~= nil, 'Unbekanntes Szenario: ' .. scenario)
if run then
	local ok, err = pcall(run)
	check(ok, tostring(err))
end

-- Verzögerte Fehler (vim.schedule, Timer) noch abwarten
wait(1000)

local messages = vim.api.nvim_exec2('messages', { output = true }).output
for line in messages:gmatch('[^\n]+') do
	if line:match('^E%d+:') or line:match('Error') or line:match('stack traceback') then
		table.insert(T.errors, line)
	end
end

local out = {}
for _, d in ipairs(T.deprecations) do table.insert(out, 'deprecated: ' .. d) end
for _, e in ipairs(T.errors) do table.insert(out, 'FEHLER: ' .. e) end
if #out > 0 then io.stdout:write(table.concat(out, '\n') .. '\n') end

vim.cmd(#T.errors > 0 and 'cquit 1' or 'qall!')
