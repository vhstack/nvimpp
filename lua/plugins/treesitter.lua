-- Prüfen, ob das Plugin überhaupt schon geladen wurde
local has_new_api = vim.fn.has('nvim-0.11') == 1
local parsers = { "c", "cpp", "lua", "python", "vim", "vimdoc" }

if has_new_api then
	local ts = require('nvim-treesitter')

	-- Parser, die noch nicht gebaut sind
	local function missing_parsers()
		local installed = {}
		for _, lang in ipairs(ts.get_installed('parsers')) do installed[lang] = true end
		return vim.tbl_filter(function(lang) return not installed[lang] end, parsers)
	end

	-- main braucht tree-sitter-CLI >= 0.26.1 (apt liefert teils 0.20.x)
	local function cli_usable()
		if vim.fn.executable('tree-sitter') ~= 1 then return false end
		local version = vim.fn.system({ 'tree-sitter', '--version' }):match('(%d+%.%d+%.%d+)')
		return version ~= nil and vim.version.ge(vim.version.parse(version), { 0, 26, 1 })
	end

	-- Schneller Weg: alle Parser vorhanden, kein Unterprozess beim Start
	local missing = missing_parsers()
	if #missing > 0 then
		if cli_usable() then
			ts.install(missing)
		else
			-- Erster Start: Parser erst bauen, wenn Mason das CLI geholt hat
			vim.api.nvim_create_autocmd('User', {
				pattern = 'MasonToolsUpdateCompleted',
				once = true,
				callback = vim.schedule_wrap(function()
					if cli_usable() then
						ts.install(missing_parsers())
					else
						vim.notify('nvimpp: tree-sitter-cli >= 0.26.1 not found, syntax highlighting without Treesitter.\n'
							.. 'Install it with :MasonInstall tree-sitter-cli or from '
							.. 'https://github.com/tree-sitter/tree-sitter/releases', vim.log.levels.WARN)
					end
				end),
			})
		end
	end

	vim.api.nvim_create_autocmd('FileType', {
	  pattern = { "c", "cpp", 'lua', 'vim' },
	  callback = function()
		-- install() oben laeuft asynchron: auf frischen Systemen ist der
		-- Parser beim ersten Oeffnen noch nicht gebaut — dann ohne
		-- Treesitter weiterarbeiten statt mit Fehlermeldung abzubrechen.
		if not pcall(vim.treesitter.start) then return end
		vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
		vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
	  end,
	})
else
	require'nvim-treesitter.configs'.setup {
		ensure_installed = parsers,

		sync_install = false,
		auto_install = true,
		highlight = {
			enable = true,
		},
		indent = {
			enable = true,
		}
	}
end
