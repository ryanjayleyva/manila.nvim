local M = {}

function M.check()
	local health = vim.health

	health.start('manila.nvim')

	if vim.fn.has('nvim-0.10') == 1 then
		health.ok('Neovim >= 0.10')
	else
		health.error('Neovim 0.10+ is required')
	end

	if vim.o.termguicolors then
		health.ok("'termguicolors' is set")
	else
		health.warn("'termguicolors' is off", 'manila sets it on :colorscheme')
	end

	if vim.g.colors_name == 'manila' then
		health.ok('colorscheme manila is active')
	else
		health.info('colorscheme manila is not active')
	end

	local ok, manila = pcall(require, 'manila')
	if not ok then
		health.error('could not load manila: ' .. tostring(manila))
		return
	end

	-- config.extend validates, theme.setup asserts that no group is defined twice
	local valid, err = pcall(function()
		require('manila.config').extend(manila.options)
	end)
	if valid then
		health.ok('config is valid')
	else
		health.error('config is invalid: ' .. tostring(err))
	end

	local built, result = pcall(require('manila.theme').setup, manila.options)
	if built then
		health.ok('highlight groups build without duplicates')
	else
		health.error('highlight groups failed: ' .. tostring(result))
	end

	local root = require('manila.extra.util').repo_root
	if vim.uv.fs_stat(root .. '/extras') then
		health.ok('extras found in ' .. root .. '/extras')
	else
		health.warn(
			'extras directory not found',
			'only a source checkout ships the terminal extras'
		)
	end
end

return M
