local eq = dofile('tests/eq.lua')
local theme = require('manila.theme')

local T = MiniTest.new_set()

T['groups merge without duplicates'] = function()
	-- groups.get asserts that no group is defined in two modules
	local colors = require('manila.colors')
	local config = require('manila.config')
	eq(pcall(require('manila.groups').get, colors, config.defaults), true)
end

T['every group is a valid highlight table'] = function()
	local ns = vim.api.nvim_create_namespace('manila_spec')
	for _, transparent in ipairs({ false, true }) do
		local options = vim.tbl_extend(
			'force',
			require('manila.config').defaults,
			{ transparent = transparent }
		)
		local _, groups = theme.setup(options)
		eq(next(groups) ~= nil, true)
		for name, def in pairs(groups) do
			eq(type(name), 'string')
			local ok, err = pcall(vim.api.nvim_set_hl, ns, name, def)
			eq(ok, true, name .. ': ' .. tostring(err))
		end
	end
end

T['highlights match the snapshot'] = function()
	local res = vim
		.system({
			vim.v.progpath,
			'--clean',
			'-l',
			'tests/snapshot.lua',
		}, { text = true })
		:wait()
	eq(res.code, 0, res.stderr)
end

return T
