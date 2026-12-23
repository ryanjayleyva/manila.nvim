-- nvim-cmp highlight groups
local M = {}

-- Kinds use the syntax colors, so they look the same in the menu and in code
local function get_kind_colors(c)
	return {
		Text = c.foreground_muted,
		Method = c.dusty_sky,
		Function = c.dusty_sky,
		Constructor = c.rainwater,
		Field = c.warm_concrete,
		Variable = c.foreground,
		Class = c.rainwater,
		Interface = c.rainwater,
		Module = c.warm_concrete,
		Property = c.warm_concrete,
		Unit = c.amber_glow,
		Value = c.amber_glow,
		Enum = c.rainwater,
		Keyword = c.sunset_coral,
		Snippet = c.dried_palm,
		Color = c.bright_red,
		File = c.dried_palm,
		Reference = c.magenta,
		Folder = c.dried_palm,
		EnumMember = c.amber_glow,
		Constant = c.amber_glow,
		Struct = c.rainwater,
		Event = c.heat_red,
		Operator = c.bright_red,
		TypeParameter = c.rainwater,
	}
end

function M.get(c)
	local groups = {
		-- The defaults inherit Pmenu, which leaves matched characters unmarked
		CmpItemAbbrMatch = { fg = c.dusty_sky, bold = true },
		CmpItemAbbrMatchFuzzy = { fg = c.dusty_sky },
		CmpItemAbbrDeprecated = { fg = c.foreground_muted, strikethrough = true },
		CmpItemMenu = { fg = c.foreground_muted, italic = true },
	}

	for kind, color in pairs(get_kind_colors(c)) do
		local group_name = 'CmpItemKind' .. kind
		groups[group_name] = { fg = color }
		groups[group_name .. 'Icon'] = { link = group_name }
	end

	return groups
end

return M
