-- Version aus VERSION-Datei lesen (Fallback: leer)
local function read_version()
	local root = vim.fn.fnamemodify(debug.getinfo(1, 'S').source:sub(2), ':h:h:h')
	local f = io.open(root .. '/VERSION', 'r')
	if not f then return '' end
	local v = (f:read('*l') or ''):gsub('%s+$', '')
	f:close()
	return v ~= '' and ('v' .. v) or ''
end

-- Logo groß (ANSI Shadow) und kompakt für schmale Fenster;
-- accent = Zeichenposition, ab der "++" beginnt
local LOGOS = {
	large = {
		accent = 33,
		lines = {
			'███╗   ██╗██╗   ██╗██╗███╗   ███╗              ',
			'████╗  ██║██║   ██║██║████╗ ████║  ██╗    ██╗  ',
			'██╔██╗ ██║██║   ██║██║██╔████╔██║██████╗██████╗',
			'██║╚██╗██║╚██╗ ██╔╝██║██║╚██╔╝██║╚═██╔═╝╚═██╔═╝',
			'██║ ╚████║ ╚████╔╝ ██║██║ ╚═╝ ██║  ╚═╝    ╚═╝  ',
			'╚═╝  ╚═══╝  ╚═══╝  ╚═╝╚═╝     ╚═╝              ',
		},
	},
	compact = {
		accent = 16,
		lines = {
			'█▄ █ █ █ █ █▀▄▀█ ▄█▄ ▄█▄',
			'█ ▀█ ▀▄▀ █ █ ▀ █  ▀   ▀ ',
		},
	},
}
local NARROW = 52  -- unterhalb dieser Breite kompaktes Logo und zweizeiliger Footer

local function current_logo()
	return vim.o.columns < NARROW and LOGOS.compact or LOGOS.large
end

-- Untertitel: nur die Version, vhstack steht bereits im Footer
local SUBTITLE = read_version()

-- Header-Tabelle wird bei Größenänderung in place befüllt, weil dashboard-nvim
-- beim VimResized-Neuzeichnen dieselbe Tabelle wiederverwendet
local header = {}
local function fill_header()
	for i = #header, 1, -1 do header[i] = nil end
	vim.list_extend(header, { '', '', '' })
	vim.list_extend(header, current_logo().lines)
	vim.list_extend(header, { '', SUBTITLE, '', '' })
end
fill_header()
vim.api.nvim_create_autocmd('VimResized', { callback = fill_header })

-- Lokale Funktionen
local functions = require("core.functions")

--Standard Buttons
local buttons = {
	{
		icon = '󰈙 ',
		icon_hl = 'VhIcon',
		desc = 'New file',
		desc_hl = 'VhDesc',
		key = 'n',
		keymap = 'SPC n',
		key_hl = 'VhAccent',
		action = ':enew'
	},
	{
		icon = '󰚰 ',
		icon_hl = 'VhIcon',
		desc = 'Recent files',
		desc_hl = 'VhDesc',
		key = 'r',
		keymap = 'SPC SPC',
		key_hl = 'VhAccent',
		action = ':Telescope oldfiles'
	},
	{
		icon = '󰙅 ',
		icon_hl = 'VhIcon',
		desc = 'Open tree',
		desc_hl = 'VhDesc',
		key = 'e',
		keymap = 'SPC e',
		key_hl = 'VhAccent',
		action = ':Neotree float'
	}, {
		icon = '󰈞 ',
		icon_hl = 'VhIcon',
		desc = 'Find files',
		desc_hl = 'VhDesc',
		key = 'f',
		keymap = 'SPC f f',
		key_hl = 'VhAccent',
		action = ':Telescope find_files'
	}, {
		icon = ' ',
		icon_hl = 'VhIcon',
		desc = 'Live grep',
		desc_hl = 'VhDesc',
		key = 'g',
		keymap = 'SPC f g',
		key_hl = 'VhAccent',
		action = ':Telescope live_grep'
	}
}

-- Optional: Git Branches Button nur wenn in Git-Repo
if vim.g.is_git_enabled then
    table.insert(buttons,
		{
			icon = ' ',
			icon_hl = 'VhIcon',
			desc = 'Git Branches',
			desc_hl = 'VhDesc',
			key = 'b',
			keymap = 'SPC g b',
			key_hl = 'VhAccent',
			action = ':Telescope git_branches'
		}
	)
end

-- Beenden immer als letzter Eintrag
table.insert(buttons, {
	icon = '󰈆 ',
	icon_hl = 'VhIcon',
	desc = 'Quit',
	desc_hl = 'VhDesc',
	key = 'q',
	keymap = 'SPC q',
	key_hl = 'VhAccent',
	action = ':qa'
})

-- Kürzel auf gleiche Länge auffüllen: dashboard-nvim richtet sie sonst
-- rechtsbündig aus und "SPC" springt von Zeile zu Zeile
local keymap_width = 0
for _, b in ipairs(buttons) do keymap_width = math.max(keymap_width, #b.keymap) end
for _, b in ipairs(buttons) do b.keymap = b.keymap .. (' '):rep(keymap_width - #b.keymap) end

-- Farben exakt wie vhstack.github.io (Mocha-Hintergrund, Macchiato-Akzente);
-- hell dieselben Rollen mit Catppuccin Latte. Andere Farbschemata behalten ihre Gruppen
local palettes = {
	dark  = { text = '#cad3f5', subtext = '#b8c0e0', blue = '#8aadf4', peach = '#f5a97f',
	          blue_shadow = '#4f5e87', peach_shadow = '#7f5d52' },
	light = { text = '#4c4f69', subtext = '#6c6f85', blue = '#1e66f5', peach = '#fe640b',
	          blue_shadow = '#7ca5f5', peach_shadow = '#f7a374' },
}

local function set_hl()
	local hl = vim.api.nvim_set_hl
	local site = palettes[vim.o.background]
	if (vim.g.colors_name or ''):match('^catppuccin') and site then
		hl(0, 'DashboardHeader',   { fg = site.blue, bold = true })
		hl(0, 'DashboardFooter',   { fg = site.subtext })
		hl(0, 'DashboardShortCut', { fg = site.subtext })
		hl(0, 'VhAccent',          { fg = site.peach, bold = true })
		hl(0, 'VhIcon',            { fg = site.blue })
		hl(0, 'VhDesc',            { fg = site.text })
		hl(0, 'VhShadow',          { fg = site.blue_shadow })
		hl(0, 'VhAccentShadow',    { fg = site.peach_shadow })
	else
		hl(0, 'VhAccent', { link = 'Number' })
		hl(0, 'VhIcon',   { link = 'Title' })
		hl(0, 'VhDesc',   { link = 'String' })
		hl(0, 'VhShadow', { link = 'DashboardHeader' })
		hl(0, 'VhAccentShadow', { link = 'VhAccent' })
	end
end
set_hl()
vim.api.nvim_create_autocmd('ColorScheme', { callback = set_hl })

-- Teile des Headers nachträglich einfärben (doom-Theme kennt nur eine Gruppe
-- je Bereich; Priorität über 4096, sonst gewinnt dessen nvim_buf_add_highlight)
local ns = vim.api.nvim_create_namespace('vh_dashboard')
local SHADOW = { ['╗'] = true, ['║'] = true, ['╔'] = true, ['╝'] = true, ['╚'] = true, ['═'] = true }
local function mark(buf, row, from, to, group)
	vim.api.nvim_buf_set_extmark(buf, ns, row, from, { end_col = to, hl_group = group, priority = 5000 })
end

vim.api.nvim_create_autocmd('User', {
	pattern = 'DashboardLoaded',
	callback = function()
		local buf = vim.api.nvim_get_current_buf()
		if vim.bo[buf].filetype ~= 'dashboard' then return end
		-- Nach Verkleinern bliebe die Ansicht sonst horizontal verschoben
		vim.fn.winrestview({ leftcol = 0 })
		vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)
		local accent = current_logo().accent
		for i, line in ipairs(vim.api.nvim_buf_get_lines(buf, 0, -1, false)) do
			local s = line:find('[█╚]')
			if s then
				local from = vim.fn.byteidx(line, vim.fn.charidx(line, s - 1) + accent)
				if from > 0 then mark(buf, i - 1, from, #line, 'VhAccent') end
				-- Schattenzeichen in gedecktem Ton, damit sie hinter die Blöcke zurücktreten
				for pos, ch in line:gmatch('()([\226][\149][\144-\157])') do
					if SHADOW[ch] then
						local group = (from > 0 and pos > from) and 'VhAccentShadow' or 'VhShadow'
						vim.api.nvim_buf_set_extmark(buf, ns, i - 1, pos - 1,
							{ end_col = pos - 1 + #ch, hl_group = group, priority = 5001 })
					end
				end
			elseif SUBTITLE ~= '' and vim.trim(line) == SUBTITLE then
				mark(buf, i - 1, 0, #line, 'DashboardFooter')
			end
		end
	end,
})

-- Dashboard setup
require('dashboard').setup {
    theme = 'doom',
    config = {
        header = header,
        center = buttons,
        -- Eigener Footer ersetzt die Standard-Statistik, daher hier nachgebaut
        footer = function()
            local st = require('lazy').stats()
            local stats = string.format(' %d ms  ·  %d / %d plugins', math.floor(st.startuptime + 0.5), st.loaded, st.count)
            if vim.o.columns < NARROW then
                return { '', stats, 'vhstack.github.io' }
            end
            return { '', stats .. '  ·  vhstack.github.io' }
        end,
    }
}
