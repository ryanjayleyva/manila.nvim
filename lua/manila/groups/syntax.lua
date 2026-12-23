-- Syntax and Treesitter highlight groups
local M = {}

function M.get(c)
	return {
		-- Vim syntax groups. Most Treesitter captures link to these, so they
		-- set the color for most code
		Comment = { fg = c.foreground_muted, italic = true },
		SpecialComment = { fg = c.magenta, italic = true },
		Todo = { fg = c.background, bg = c.amber_glow, bold = true },

		Constant = { fg = c.amber_glow },
		String = { fg = c.dried_palm },
		Character = { fg = c.dried_palm },
		Number = { fg = c.amber_glow },
		Boolean = { fg = c.amber_glow },
		Float = { fg = c.amber_glow },

		Identifier = { fg = c.foreground_soft },
		Function = { fg = c.dusty_sky },

		Statement = { fg = c.sunset_coral },
		Conditional = { fg = c.sunset_coral },
		Repeat = { fg = c.sunset_coral },
		Label = { fg = c.sunset_coral },
		Keyword = { fg = c.sunset_coral },
		Exception = { fg = c.sunset_coral },
		Operator = { fg = c.foreground_soft },

		PreProc = { fg = c.magenta },
		Include = { fg = c.magenta },
		Define = { fg = c.magenta },
		Macro = { fg = c.magenta },
		PreCondit = { fg = c.magenta },

		Type = { fg = c.rainwater },
		StorageClass = { fg = c.rainwater },
		Structure = { fg = c.rainwater },
		Typedef = { fg = c.rainwater },

		Special = { fg = c.bright_magenta },
		SpecialChar = { fg = c.bright_magenta },
		Tag = { fg = c.sunset_coral },
		Delimiter = { fg = c.foreground_muted },
		Debug = { fg = c.error },

		Underlined = { fg = c.dusty_sky, underline = true },
		Error = { fg = c.error },
		Ignore = { fg = c.foreground_muted },

		Added = { fg = c.dried_palm },
		Changed = { fg = c.dusty_sky },
		Removed = { fg = c.error },

		-- Treesitter captures that differ from their Vim group
		['@variable'] = { fg = c.foreground_soft },
		['@variable.parameter'] = { fg = c.bright_magenta },
		['@variable.builtin'] = { fg = c.heat_red },
		['@property'] = { fg = c.foreground },
		['@module'] = { fg = c.foreground },
		['@constructor'] = { fg = c.rainwater },
		['@attribute'] = { fg = c.magenta },

		['@function.builtin'] = { fg = c.dusty_sky, italic = true },
		['@constant.builtin'] = { fg = c.amber_glow, italic = true },
		['@type.builtin'] = { fg = c.rainwater, italic = true },
		['@string.escape'] = { fg = c.bright_magenta },
		['@string.regexp'] = { fg = c.bright_yellow },
		['@string.special.url'] = { fg = c.dusty_sky, underline = true },

		['@tag'] = { fg = c.sunset_coral },
		['@tag.attribute'] = { fg = c.foreground },
		['@tag.delimiter'] = { fg = c.foreground_muted },
		['@punctuation.delimiter'] = { fg = c.foreground_muted },
		['@punctuation.bracket'] = { fg = c.foreground_muted },
		['@punctuation.special'] = { fg = c.bright_red },

		['@comment.error'] = { fg = c.background, bg = c.error, bold = true },
		['@comment.warning'] = { fg = c.background, bg = c.warning, bold = true },
		['@comment.todo'] = { link = 'Todo' },
		['@comment.note'] = { fg = c.background, bg = c.info, bold = true },

		-- Markup (Markdown, help files, ...)
		['@markup.heading'] = { fg = c.sunset_coral, bold = true },
		['@markup.strong'] = { bold = true },
		['@markup.italic'] = { italic = true },
		['@markup.strikethrough'] = { strikethrough = true },
		['@markup.underline'] = { underline = true },
		['@markup.link'] = { fg = c.dusty_sky },
		['@markup.link.url'] = { fg = c.dusty_sky, underline = true },
		['@markup.raw'] = { fg = c.dried_palm },
		['@markup.list'] = { fg = c.bright_red },

		-- Diff
		['@diff.plus'] = { link = 'Added' },
		['@diff.minus'] = { link = 'Removed' },
		['@diff.delta'] = { link = 'Changed' },

		-- LSP semantic tokens draw above Treesitter. Without this link, builtins
		-- such as this and self would take the plain variable color
		['@lsp.typemod.variable.defaultLibrary'] = { link = '@variable.builtin' },
	}
end

return M
