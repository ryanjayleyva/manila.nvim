-- telescope.nvim highlight groups
local M = {}

function M.get(c)
	return {
		-- The picker uses the float colors so it stands out from the editor
		TelescopeNormal = { link = 'NormalFloat' },
		TelescopeBorder = { link = 'FloatBorder' },
		TelescopeTitle = { link = 'FloatTitle' },

		-- Same as nvim-cmp, so matched characters look the same in both
		TelescopeMatching = { fg = c.dusty_sky, bold = true },

		TelescopePromptPrefix = { fg = c.heat_red },
		TelescopeSelectionCaret = { fg = c.heat_red, bg = c.background_selection },

		-- NonText is too dark to read for these
		TelescopePromptCounter = { fg = c.foreground_muted },
		TelescopePreviewHyphen = { fg = c.foreground_muted },
		TelescopeResultsDiffUntracked = { link = 'Added' },
	}
end

return M
