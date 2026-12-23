-- nvim-dap and nvim-dap-ui highlight groups
local M = {}

function M.get(c)
	return {
		-- nvim-dap draws the stopped line with debugPC, which is empty by default
		debugPC = { bg = c.background_selection },

		-- Sign groups. nvim-dap does not use them until a sign definition
		-- sets texthl, for example vim.fn.sign_define('DapBreakpoint', {
		-- texthl = 'DapBreakpoint' })
		DapBreakpoint = { fg = c.heat_red },
		DapBreakpointCondition = { fg = c.amber_glow },
		DapBreakpointRejected = { fg = c.foreground_muted },
		DapLogPoint = { fg = c.dusty_sky },
		DapStopped = { fg = c.dried_palm },

		-- Same as the other floating windows
		DapUIFloatBorder = { link = 'FloatBorder' },
		-- The stop button is red, as a destructive action
		DapUIStop = { fg = c.heat_red },
	}
end

return M
