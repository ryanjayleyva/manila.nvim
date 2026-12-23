local config = require('manila.config')
local groups = require('manila.groups')

local M = {}

---Build the colors and highlight groups for `options`. Pure: nothing is
---applied and the cached `manila.colors` table is never mutated.
---@param options? manila.Config defaults when omitted
---@return manila.Colors colors
---@return table<string, vim.api.keyset.highlight> groups
function M.setup(options)
	options = options or config.defaults
	local colors = vim.deepcopy(require('manila.colors'))
	options.on_colors(colors)
	local hl = groups.get(colors, options)
	options.on_highlights(hl, colors)
	return colors, hl
end

return M
