-- vim-dadbod-ui highlight groups
local M = {}

function M.get(c)
	local status_groups = {
		dbui_connection_ok = { fg = c.dried_palm },
		dbui_connection_error = { fg = c.heat_red },
	}

	-- The plugin sets these two with fixed colors each time its buffer opens,
	-- after the colorscheme has loaded, so they are applied again afterward
	local group = vim.api.nvim_create_augroup('ManilaDadbod', { clear = true })
	vim.api.nvim_create_autocmd('FileType', {
		group = group,
		pattern = 'dbui',
		callback = function()
			vim.schedule(function()
				for name, def in pairs(status_groups) do
					vim.api.nvim_set_hl(0, name, def)
				end
			end)
		end,
	})

	return status_groups
end

return M
