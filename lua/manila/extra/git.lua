-- git: color settings to paste into ~/.gitconfig
local shared = require('manila.extra.util')
local colors = shared.colors

-- git only knows the 16 terminal color names, which follow the terminal palette
-- and cannot reach sky or amber exactly, so every color is a quoted hex.
-- The quotes are needed because # starts a comment in a git config.
--
-- Roles match the other terminal extras: palm is added or clean, rainwater is
-- modified and remote, sky is untracked and local, coral is removed and
-- conflicted, amber is commits and tags, magenta is hunks and upstream, and
-- muted is metadata.
--
-- Each section is a name followed by its { key, value } pairs. A value is a hex
-- or, for the whitespace error, a foreground and background pair.
local sections = {
	{
		'color "status"',
		{
			{ 'header', colors.foreground_muted },
			{ 'added', colors.dried_palm },
			{ 'updated', colors.dried_palm },
			{ 'changed', colors.rainwater },
			{ 'untracked', colors.dusty_sky },
			{ 'branch', colors.dusty_sky },
			{ 'nobranch', colors.sunset_coral },
			{ 'unmerged', colors.sunset_coral },
		},
	},
	{
		'color "branch"',
		{
			{ 'current', colors.dried_palm },
			{ 'local', colors.dusty_sky },
			{ 'remote', colors.rainwater },
			{ 'upstream', colors.magenta },
			{ 'plain', colors.jeepney_cream },
		},
	},
	{
		'color "diff"',
		{
			{ 'meta', colors.foreground_muted },
			{ 'frag', colors.magenta },
			{ 'func', colors.dusty_sky },
			{ 'old', colors.sunset_coral },
			{ 'new', colors.dried_palm },
			{ 'commit', colors.amber_glow },
			-- Dark text on a coral block, as the Neovim inline diff does
			{ 'whitespace', colors.background .. '" "' .. colors.sunset_coral },
		},
	},
	{
		'color "decorate"',
		{
			{ 'HEAD', colors.dried_palm },
			{ 'branch', colors.dusty_sky },
			{ 'remoteBranch', colors.rainwater },
			{ 'tag', colors.amber_glow },
			{ 'stash', colors.magenta },
			{ 'grafted', colors.foreground_muted },
		},
	},
}

local function build_gitconfig()
	local lines = {
		'# git colors for manila.nvim',
		'# Copy these sections into ~/.gitconfig, or into ~/.config/git/config',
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
	['extras/git/.gitconfig'] = build_gitconfig(),
}
