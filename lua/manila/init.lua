local config = require('manila.config')

local M = {}

---@type manila.Config
M.options = config.defaults

-- Groups from the previous colorscheme stay unless they are cleared
local function reset_highlights()
	vim.cmd('highlight clear')
	if vim.fn.exists('syntax_on') == 1 then
		vim.cmd('syntax reset')
	end
end

---@param user_options? manila.UserConfig
function M.setup(user_options)
	M.options = config.extend(M.options, user_options)
	-- Options apply on load, so reload when the colorscheme is already active
	if vim.g.colors_name == 'manila' then
		M.load()
	end
end

function M.load()
	if vim.fn.has('nvim-0.10') == 0 then
		vim.notify('manila.nvim requires Neovim 0.10+', vim.log.levels.WARN)
		return
	end

	reset_highlights()
	vim.o.background = 'dark'
	vim.o.termguicolors = true
	vim.g.colors_name = 'manila'

	local colors, groups = require('manila.theme').setup(M.options)
	for name, definition in pairs(groups) do
		vim.api.nvim_set_hl(0, name, definition)
	end
	for index, color in ipairs(colors.terminal) do
		vim.g['terminal_color_' .. (index - 1)] = color
	end
end

return M
