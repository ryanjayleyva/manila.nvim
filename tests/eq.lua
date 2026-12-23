-- mini.test's equality takes no message, so report it here
---@param actual any
---@param expected any
---@param message? string
return function(actual, expected, message)
	if not vim.deep_equal(actual, expected) then
		error(
			('%s\nexpected: %s\nactual: %s'):format(
				message or 'not equal',
				vim.inspect(expected),
				vim.inspect(actual)
			),
			2
		)
	end
end
