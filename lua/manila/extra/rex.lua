-- Rex: the Ghostty theme body under a Rex header, since Rex reads the same format
local shared = require('manila.extra.util')
local ghostty = require('manila.extra.ghostty')['extras/ghostty/manila']

-- Everything from the first palette line on is identical to the Ghostty theme
local body = ghostty:match('palette = .*$')

local header = {
	'# Rex colors for manila.nvim',
	'# ' .. shared.generated_note,
	'# Import this file in Rex to use manila.',
	'# Same format as the Ghostty theme, which is at extras/ghostty/manila.',
	'',
}

return {
	['extras/rex/manila'] = table.concat(header, '\n') .. '\n' .. body,
}
