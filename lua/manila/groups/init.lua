-- Merges every highlight group module into one name-keyed table
local M = {}

-- Modules are required lazily, one name per file in lua/manila/groups/
local modules = {
	'editor',
	'syntax',
	'plugins.gitsigns',
	'plugins.cmp',
	'plugins.telescope',
	'plugins.treesitter-context',
	'plugins.dap',
	'plugins.neotest',
	'plugins.mason',
	'plugins.kulala',
	'plugins.dadbod',
}

---@param colors manila.Colors
---@param opts manila.Config
---@return table<string, vim.api.keyset.highlight>
function M.get(colors, opts)
	local groups, owner = {}, {}
	for _, name in ipairs(modules) do
		local module = require('manila.groups.' .. name)
		for group, definition in pairs(module.get(colors, opts)) do
			-- A later module would silently replace the earlier definition
			assert(
				owner[group] == nil,
				('highlight group %s is defined in both %s and %s'):format(
					group,
					owner[group],
					name
				)
			)
			groups[group] = definition
			owner[group] = name
		end
	end
	return groups
end

return M
