-- mason.nvim highlight groups
local M = {}

function M.get(c)
	return {
		-- Backdrop behind the window
		MasonBackdrop = { bg = c.background_panel },

		-- Window headers
		MasonHeader = { fg = c.background, bg = c.heat_red, bold = true },
		MasonHeaderSecondary = { fg = c.background, bg = c.dusty_sky, bold = true },

		-- Primary accent, also used by MasonLink
		MasonHighlight = { fg = c.dusty_sky },
		MasonHighlightBlock = { fg = c.background, bg = c.dusty_sky },
		MasonHighlightBlockBold = {
			fg = c.background,
			bg = c.dusty_sky,
			bold = true,
		},

		-- Secondary accent
		MasonHighlightSecondary = { fg = c.amber_glow },
		MasonHighlightBlockSecondary = { fg = c.background, bg = c.amber_glow },
		MasonHighlightBlockBoldSecondary = {
			fg = c.background,
			bg = c.amber_glow,
			bold = true,
		},

		-- Muted text, such as versions and descriptions
		MasonMuted = { fg = c.foreground_muted },
		MasonMutedBlock = { fg = c.background, bg = c.foreground_muted },
		MasonMutedBlockBold = {
			fg = c.background,
			bg = c.foreground_muted,
			bold = true,
		},
	}
end

return M
