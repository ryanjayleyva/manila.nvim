local eq = dofile('tests/eq.lua')

local T = MiniTest.new_set()

T['generated extras are up to date'] = function()
	-- check() builds every file in memory and exits 1 if one differs on disk
	local res = vim
		.system({
			vim.v.progpath,
			'--headless',
			'-u',
			'NONE',
			'--cmd',
			'set rtp^=.',
			'-c',
			"lua require('manila.extra').check()",
			'-c',
			'qa',
		}, { text = true })
		:wait()
	eq(res.code, 0, res.stderr)
end

T['README lists every hex in colors.lua'] = function()
	local readme = table.concat(vim.fn.readfile('README.md'), '\n'):lower()
	local colors = require('manila.colors')
	for name, value in pairs(colors) do
		if name ~= 'terminal' then
			eq(readme:find(value:lower(), 1, true) ~= nil, true, name .. ' ' .. value)
		end
	end
end

return T
