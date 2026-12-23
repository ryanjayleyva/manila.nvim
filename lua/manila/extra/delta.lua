-- delta: a gitconfig that sets up delta as the git pager, in manila colors
local shared = require('manila.extra.util')
local colors = shared.colors

-- Every color is a palette color, so delta matches the git, Neovim and
-- terminal extras. Roles follow extras/git: palm is added, coral is removed,
-- magenta is hunks, amber is commits, sky is files and functions, and muted
-- is metadata.
--
-- A changed line keeps its syntax colors on a subtle background, and the words
-- that changed within it sit on the selection background, so the palette's two
-- neutral backgrounds mark the line and the change. The line number columns
-- carry the added or removed color. Code is highlighted with the ansi syntax
-- theme, which uses the terminal's 16 colors, so it follows the manila theme
-- of your terminal and needs no theme file.
--
-- A style is a string of delta style words. Quoting the whole value keeps the
-- # of a hex from starting a comment in a git config.
local function syntax_on(hex)
	return 'syntax ' .. hex
end

local sections = {
	{
		'core',
		{
			{ 'pager', 'delta' },
		},
	},
	{
		'interactive',
		{
			{ 'diffFilter', 'delta --color-only' },
		},
	},
	{
		'delta',
		{
			{ 'syntax-theme', 'ansi' },
			{ 'navigate', 'true' },
			{ 'line-numbers', 'true' },

			{ 'minus-style', syntax_on(colors.background_subtle) },
			{ 'minus-non-emph-style', syntax_on(colors.background_subtle) },
			{ 'minus-emph-style', syntax_on(colors.background_selection) },
			{
				'minus-empty-line-marker-style',
				syntax_on(colors.background_subtle),
			},
			{ 'line-numbers-minus-style', colors.sunset_coral },

			{ 'plus-style', syntax_on(colors.background_subtle) },
			{ 'plus-non-emph-style', syntax_on(colors.background_subtle) },
			{ 'plus-emph-style', syntax_on(colors.background_selection) },
			{
				'plus-empty-line-marker-style',
				syntax_on(colors.background_subtle),
			},
			{ 'line-numbers-plus-style', colors.dried_palm },

			{ 'line-numbers-zero-style', colors.foreground_muted },
			{ 'line-numbers-left-style', colors.border },
			{ 'line-numbers-right-style', colors.border },

			{ 'commit-decoration-style', colors.amber_glow },
			{ 'commit-style', colors.amber_glow },
			{ 'file-style', colors.dusty_sky },
			{ 'file-decoration-style', colors.border .. ' ul' },
			{ 'hunk-header-style', 'file line-number syntax' },
			{ 'hunk-header-file-style', colors.dusty_sky },
			{ 'hunk-header-line-number-style', colors.magenta },
			{
				'hunk-header-decoration-style',
				colors.border .. ' box',
			},
		},
	},
}

local function build_gitconfig()
	local lines = {
		'# delta colors for manila.nvim',
		'# Include this file from ~/.gitconfig:',
		'#   [include]',
		'#       path = ~/.config/delta/manila.gitconfig',
		'# Colors are exact hex, so they need a truecolor terminal',
		'# ' .. shared.generated_note,
	}

	for _, section in ipairs(sections) do
		table.insert(lines, '')
		table.insert(lines, ('[%s]'):format(section[1]))
		for _, pair in ipairs(section[2]) do
			table.insert(lines, ('\t%s = "%s"'):format(pair[1], pair[2]))
		end
	end

	return shared.join_lines(lines)
end

return {
	['extras/delta/manila.gitconfig'] = build_gitconfig(),
}
