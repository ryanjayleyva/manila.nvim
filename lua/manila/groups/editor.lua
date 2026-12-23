-- Editor UI highlight groups (Normal, StatusLine, Pmenu, ...)
local M = {}

function M.get(c, opts)
	-- Transparent mode uses the terminal background
	local background = opts.transparent and 'NONE' or c.background

	return {
		-- Base
		Normal = { fg = c.foreground, bg = background },
		NormalNC = { link = 'Normal' },
		NormalFloat = { fg = c.foreground, bg = c.background_popup },
		FloatBorder = { fg = c.border, bg = c.background_popup },
		FloatTitle = { fg = c.sunset_coral, bg = c.background_popup, bold = true },
		-- Blend values set how much of the editor shows through
		FloatShadow = { bg = c.background_panel, blend = 80 },
		FloatShadowThrough = { bg = c.background_panel, blend = 100 },
		MsgArea = { fg = c.foreground },
		EndOfBuffer = { fg = background },

		-- Cursor
		Cursor = { fg = c.background, bg = c.foreground },
		lCursor = { link = 'Cursor' },
		CursorIM = { link = 'Cursor' },
		TermCursor = { link = 'Cursor' },
		CursorLine = { bg = c.background_cursorline },
		CursorColumn = { bg = c.background_cursorline },
		ColorColumn = { bg = c.background_subtle },

		-- Gutter
		-- No bg on the gutter, so it follows each window (editor, float, preview)
		LineNr = { fg = c.line_nr },
		CursorLineNr = {
			fg = c.sunset_coral,
			bg = c.background_cursorline,
			bold = true,
		},
		SignColumn = { fg = c.foreground_muted },
		FoldColumn = { fg = c.foreground_muted },
		Folded = { fg = c.foreground_muted, bg = c.background_subtle },

		-- Selection and search
		Visual = { bg = c.background_selection },
		VisualNOS = { link = 'Visual' },
		Search = { fg = c.background, bg = c.amber_glow },
		IncSearch = { fg = c.background, bg = c.sunset_coral },
		CurSearch = { link = 'IncSearch' },
		Substitute = { fg = c.background, bg = c.heat_red },
		MatchParen = {
			fg = c.sunset_coral,
			bg = c.background_selection,
			bold = true,
		},

		-- Windows and splits
		WinSeparator = { fg = c.separator },
		VertSplit = { link = 'WinSeparator' },
		-- A coral bar with dark text marks the active window
		StatusLine = { fg = c.background, bg = c.sunset_coral },
		StatusLineNC = { fg = c.foreground_muted, bg = c.background_panel },
		WinBar = { fg = c.foreground, bg = background },
		WinBarNC = { fg = c.foreground_muted, bg = background },
		TabLine = { fg = c.foreground_muted, bg = c.background_panel },
		TabLineFill = { bg = c.background_panel },
		TabLineSel = { fg = c.sunset_coral, bg = background, bold = true },

		-- Completion and wildmenu
		Pmenu = { fg = c.foreground, bg = c.background_popup },
		PmenuSel = { fg = c.foreground, bg = c.background_selection },
		PmenuSbar = { bg = c.background_popup },
		PmenuThumb = { bg = c.border },
		WildMenu = { link = 'PmenuSel' },

		-- Invisible characters
		NonText = { fg = c.border },
		Whitespace = { fg = c.border },
		SpecialKey = { fg = c.border },
		Conceal = { fg = c.foreground_muted },

		-- Messages
		Title = { fg = c.foreground, bold = true },
		Directory = { fg = c.dusty_sky },
		ErrorMsg = { fg = c.error },
		WarningMsg = { fg = c.warning },
		MoreMsg = { fg = c.dried_palm },
		OkMsg = { fg = c.dried_palm },
		ModeMsg = { fg = c.foreground },
		Question = { fg = c.dried_palm },
		QuickFixLine = { bg = c.background_selection },

		-- Diagnostics
		DiagnosticError = { fg = c.error },
		DiagnosticWarn = { fg = c.warning },
		DiagnosticInfo = { fg = c.info },
		DiagnosticHint = { fg = c.hint },
		DiagnosticOk = { fg = c.dried_palm },
		DiagnosticDeprecated = { sp = c.foreground_muted, strikethrough = true },
		DiagnosticUnderlineError = { undercurl = true, sp = c.error },
		DiagnosticUnderlineWarn = { undercurl = true, sp = c.warning },
		DiagnosticUnderlineInfo = { undercurl = true, sp = c.info },
		DiagnosticUnderlineHint = { undercurl = true, sp = c.hint },
		DiagnosticUnderlineOk = { undercurl = true, sp = c.dried_palm },

		-- Text the editor adds for LSP. These default to NonText, which is
		-- too dark to read
		LspInlayHint = { fg = c.foreground_soft },
		LspCodeLens = { link = 'LspInlayHint' },
		LspCodeLensSeparator = { link = 'LspInlayHint' },
		-- Ghost text stays dim so it does not look like typed code
		ComplHint = { fg = c.foreground_muted },

		-- Spelling
		SpellBad = { undercurl = true, sp = c.error },
		SpellCap = { undercurl = true, sp = c.warning },
		SpellLocal = { undercurl = true, sp = c.info },
		SpellRare = { undercurl = true, sp = c.magenta },

		-- Diff. Backgrounds only, so syntax colors stay readable
		DiffAdd = { bg = c.diff_add },
		DiffChange = { bg = c.diff_change },
		DiffDelete = { fg = c.error, bg = c.diff_delete },
		DiffText = { bg = c.background_selection },
	}
end

return M
