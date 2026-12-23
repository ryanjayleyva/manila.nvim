-- neotest highlight groups
local M = {}

function M.get(c)
	return {
		-- Test status
		NeotestPassed = { fg = c.dried_palm },
		NeotestFailed = { fg = c.heat_red },
		NeotestRunning = { fg = c.amber_glow },
		NeotestSkipped = { fg = c.dusty_sky },
		NeotestWatching = { fg = c.amber_glow },
		NeotestTarget = { fg = c.heat_red },

		-- Summary tree
		NeotestNamespace = { fg = c.sunset_coral },
		NeotestFile = { fg = c.dusty_sky },
		NeotestDir = { fg = c.dusty_sky },
		NeotestAdapterName = { fg = c.sunset_coral, bold = true },
		NeotestIndent = { fg = c.border },
		NeotestExpandMarker = { fg = c.foreground_muted },
		NeotestMarked = { fg = c.amber_glow, bold = true },
		NeotestWinSelect = { fg = c.dusty_sky, bold = true },
	}
end

return M
