-- gitsigns.nvim highlight groups
local M = {}

function M.get(c)
	return {
		-- Number column, line and staged variants derive from these three
		GitSignsAdd = { fg = c.dried_palm },
		GitSignsChange = { fg = c.dusty_sky },
		GitSignsDelete = { fg = c.heat_red },
		-- NonText is too dark to read for blame text
		GitSignsCurrentLineBlame = { fg = c.foreground_muted, italic = true },
		-- Changed words get a colored block instead of inverted cursor colors
		GitSignsAddInline = { fg = c.background, bg = c.dried_palm },
		GitSignsChangeInline = { fg = c.background, bg = c.dusty_sky },
		GitSignsDeleteInline = { fg = c.background, bg = c.heat_red },
	}
end

return M
