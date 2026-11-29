-- Farben von vhstack.github.io (dunkel) und Catppuccin Latte (hell) für Dashboard und which-key
local M = {}

M.palettes = {
	dark  = { text = '#cad3f5', subtext = '#b8c0e0', blue = '#8aadf4', peach = '#f5a97f',
	          blue_shadow = '#4f5e87', peach_shadow = '#7f5d52' },
	light = { text = '#4c4f69', subtext = '#6c6f85', blue = '#1e66f5', peach = '#fe640b',
	          blue_shadow = '#7ca5f5', peach_shadow = '#f7a374' },
}

-- Palette nur bei Catppuccin, andere Farbschemata behalten ihre eigenen Farben
function M.get()
	if not (vim.g.colors_name or ''):match('^catppuccin') then return nil end
	return M.palettes[vim.o.background]
end

return M
