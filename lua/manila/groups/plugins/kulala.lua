-- kulala.nvim highlight groups
local M = {}

function M.get(c)
	-- HTTP method colors in the OpenAPI panel, replacing the fixed Swagger colors
	return {
		KulalaOpenAPIMethodGet = { fg = c.dusty_sky, bold = true },
		KulalaOpenAPIMethodPost = { fg = c.dried_palm, bold = true },
		KulalaOpenAPIMethodPut = { fg = c.amber_glow, bold = true },
		KulalaOpenAPIMethodDelete = { fg = c.heat_red, bold = true },
		KulalaOpenAPIMethodPatch = { fg = c.dried_palm, bold = true },
		KulalaOpenAPIMethodHead = { fg = c.sunset_coral, bold = true },
		KulalaOpenAPIMethodOptions = { fg = c.magenta, bold = true },
	}
end

return M
