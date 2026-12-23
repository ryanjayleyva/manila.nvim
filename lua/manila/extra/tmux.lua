-- tmux: one config file, written from a template
local shared = require('manila.extra.util')
local colors = shared.colors

-- tmux uses #{...}, %Y and @ itself, so palette colors are marked with {{name}}
local template = [[
# tmux colors for manila.nvim
# Copy this file to ~/.config/tmux/manila.tmux, then add to your tmux.conf:
#   source-file ~/.config/tmux/manila.tmux
# {{generated_note}}

set -g mode-style "fg={{foreground}},bg={{background_selection}}"

set -g message-style "fg={{sunset_coral}},bg={{background_popup}}"
set -g message-command-style "fg={{sunset_coral}},bg={{background_popup}}"

set -g pane-border-style "fg={{border}}"
set -g pane-active-border-style "fg={{sunset_coral}}"

set -g status "on"
set -g status-justify "left"
set -g status-style "fg={{foreground}},bg={{background_panel}}"

set -g status-left-length "100"
set -g status-right-length "100"
set -g status-left-style NONE
set -g status-right-style NONE

# A coral block with dark text marks the session, as in the Neovim statusline
set -g status-left "#[fg={{background}},bg={{sunset_coral}},bold] #S #[default] "
set -g status-right "#{prefix_highlight} #[fg={{bright_blue}},bg={{background_subtle}}] %Y-%m-%d  %I:%M %p #[fg={{background}},bg={{sunset_coral}},bold] #h "
if-shell '[ "$(tmux show-option -gqv "clock-mode-style")" = "24" ]' {
  set -g status-right "#{prefix_highlight} #[fg={{bright_blue}},bg={{background_subtle}}] %Y-%m-%d  %H:%M #[fg={{background}},bg={{sunset_coral}},bold] #h "
}

setw -g window-status-separator ""
setw -g window-status-style "NONE,fg={{foreground_muted}},bg={{background_panel}}"
setw -g window-status-activity-style "underscore,fg={{amber_glow}},bg={{background_panel}}"
setw -g window-status-format " #I  #W #F "
setw -g window-status-current-format "#[fg={{sunset_coral}},bg={{background_subtle}},bold] #I  #W #F "

# tmux-plugins/tmux-prefix-highlight support
set -g @prefix_highlight_fg "{{background}}"
set -g @prefix_highlight_bg "{{amber_glow}}"
]]

local function build_tmux_config()
	return (
		template:gsub('{{([%w_]+)}}', function(name)
			if name == 'generated_note' then
				return shared.generated_note
			end
			return assert(colors[name], 'colors.lua has no color named ' .. name)
		end)
	)
end

return {
	['extras/tmux/manila.tmux'] = build_tmux_config(),
}
