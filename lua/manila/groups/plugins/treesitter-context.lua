-- nvim-treesitter-context highlight groups
local M = {}

function M.get(c)
	return {
		-- Opaque even in transparent mode, so scrolling code does not show through
		TreesitterContext = { fg = c.foreground, bg = c.background },
		TreesitterContextLineNumber = { fg = c.sunset_coral },
		-- The separator is drawn in the background color, which hides it
		TreesitterContextSeparator = { fg = c.background },
	}
end

return M
