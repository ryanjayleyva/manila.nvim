---@class manila.Colors
---@field soft_black string
---@field jeepney_cream string
---@field warm_black string
---@field dusty_mauve string
---@field faded_ash string
---@field urban_dust string
---@field dusty_sky string
---@field sunset_coral string
---@field dried_palm string
---@field warm_concrete string
---@field amber_glow string
---@field rainwater string
---@field heat_red string
---@field magenta string
---@field bright_red string
---@field bright_green string
---@field bright_yellow string
---@field bright_blue string
---@field bright_magenta string
---@field bright_cyan string
---@field background string
---@field background_panel string statusline and sidebars
---@field background_popup string floating windows and menus
---@field background_subtle string
---@field background_cursorline string
---@field background_selection string
---@field foreground string
---@field foreground_soft string variables and inlay hints
---@field foreground_muted string comments and inactive text
---@field line_nr string
---@field border string
---@field separator string
---@field error string
---@field warning string
---@field info string
---@field hint string
---@field diff_add string
---@field diff_delete string
---@field diff_change string
---@field terminal string[] the 16 ANSI colors, entry n is terminal color n - 1
local M = {
	-- Palette from PLAN.md: Soft Black, Urban Tropical, Humid Manila Nights
	soft_black = '#141312',
	jeepney_cream = '#e0cba6',
	warm_black = '#282624',
	dusty_mauve = '#403536',
	faded_ash = '#77716c',
	urban_dust = '#827c75',
	dusty_sky = '#849ba6',
	sunset_coral = '#d58c79',
	dried_palm = '#a5a17d',
	warm_concrete = '#d4c5ac',
	amber_glow = '#d6ad70',
	rainwater = '#91aaa5',
	heat_red = '#d47770',

	-- Not in the plan: ANSI magenta and the bright variants of the accents
	magenta = '#b891a0',
	bright_red = '#e08c85',
	bright_green = '#b8b491',
	bright_yellow = '#e4bf86',
	bright_blue = '#9cb2bd',
	bright_magenta = '#cda5b3',
	bright_cyan = '#a6bfba',
}

-- Editor roles
M.background = M.soft_black
M.background_panel = '#0f0e0d' -- darker than the editor, for statusline and sidebars
M.background_popup = M.warm_black -- Pmenu
M.background_subtle = M.warm_black
M.background_cursorline = M.warm_black
M.background_selection = M.dusty_mauve -- Visual, PmenuSel
M.foreground = M.jeepney_cream
M.foreground_soft = M.warm_concrete
M.foreground_muted = M.urban_dust
M.line_nr = M.faded_ash
M.border = '#514b46' -- FloatBorder
M.separator = '#393633' -- WinSeparator

-- Diagnostics and diffs
M.error = M.heat_red
M.warning = M.amber_glow
M.info = M.dusty_sky
M.hint = M.rainwater
M.diff_add = '#303b32'
M.diff_delete = '#493333'
M.diff_change = '#343941'

-- ANSI order is the order of this list, and the only place it is written
M.terminal = {}
for index, name in ipairs({
	'soft_black',
	'heat_red',
	'dried_palm',
	'amber_glow',
	'dusty_sky',
	'magenta',
	'rainwater',
	'warm_concrete',
	'faded_ash',
	'bright_red',
	'bright_green',
	'bright_yellow',
	'bright_blue',
	'bright_magenta',
	'bright_cyan',
	'jeepney_cream',
}) do
	M.terminal[index] = M[name]
end

return M
