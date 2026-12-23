# manila.nvim

![manila.nvim preview](assets/manila-nvim-preview.png)

A dark Neovim colorscheme written in Lua: Soft Black, Urban Tropical, Humid
Manila Nights. Warm cream text on a soft black background, with coral, amber,
palm and sky accents.

## Features

- Editor, syntax, Treesitter and LSP semantic token highlights
- Plugin highlights for gitsigns, nvim-cmp, telescope, nvim-treesitter-context,
  nvim-dap, neotest, mason, kulala and vim-dadbod-ui
- The 16 terminal colors set inside Neovim, so `:terminal` matches the theme
- Matching themes for Ghostty, WezTerm, tmux, git, delta, fzf, eza,
  powerlevel10k and zsh syntax highlighting, in [extras](#extras)

## Requirements

Neovim 0.10 or newer and a truecolor terminal. `vim.pack` needs Neovim 0.12.

## Installation

With `vim.pack`, the plugin manager built into Neovim 0.12 and newer:

```lua
vim.pack.add({ 'https://github.com/ryanjayleyva/manila.nvim' })
vim.cmd.colorscheme('manila')
```

With [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
  'ryanjayleyva/manila.nvim',
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd.colorscheme('manila')
  end,
}
```

## Options

Call `setup` before loading the colorscheme. These are the defaults:

```lua
require('manila').setup({
  -- Use the terminal background instead of the theme background
  transparent = false,
  -- Retint the palette, see Hooks
  on_colors = function(colors) end,
  -- Change or add highlight groups, see Hooks
  on_highlights = function(groups, colors) end,
})
```

Invalid option types raise an error at `setup`. Calling `setup` while manila is
the active colorscheme reloads it.

### Transparent background

Set `transparent = true` before loading the colorscheme.

With `vim.pack`:

```lua
vim.pack.add({ 'https://github.com/ryanjayleyva/manila.nvim' })
require('manila').setup({ transparent = true })
vim.cmd.colorscheme('manila')
```

With lazy.nvim:

```lua
{
  'ryanjayleyva/manila.nvim',
  lazy = false,
  priority = 1000,
  config = function()
    require('manila').setup({ transparent = true })
    vim.cmd.colorscheme('manila')
  end,
}
```

The editor, winbar and selected tab then use your terminal's background, so
set the opacity or blur in the terminal itself. Floating windows, the
statusline and the treesitter-context bar stay opaque.

### Hooks

`on_colors` runs first and receives a copy of the palette, so changing it never
touches the shared one. Every group is then built from the changed colors.
The fields are the names in the [palette](#palette) tables.

```lua
require('manila').setup({
  on_colors = function(colors)
    colors.background = '#141312'
    colors.sunset_coral = '#e0907c'
  end,
})
```

`on_highlights` runs last and receives the table of every group, keyed by
name, plus the colors. Each value is a `nvim_set_hl` definition. Change a
group, replace it, or add your own:

```lua
require('manila').setup({
  on_highlights = function(groups, colors)
    groups.Comment = { fg = colors.foreground_soft, italic = true }
    groups.CursorLine = { bg = colors.background_selection }
    groups.MyPluginTitle = { link = 'Title' }
  end,
})
```

For autocompletion on `colors` and `groups`, the `manila.Colors` and
`manila.Config` types are annotated for lua-language-server. See `:help manila`
for the full reference.

## Palette

Soft Black, Urban Tropical, Humid Manila Nights. Every color is defined in
`lua/manila/colors.lua`.

### Named colors

| Name          | Color     | Used for                |
| ------------- | --------- | ----------------------- |
| soft_black    | `#141312` | editor background       |
| jeepney_cream | `#e0cba6` | foreground, titles      |
| warm_black    | `#282624` | cursor line, popup menu |
| dusty_mauve   | `#403536` | visual selection        |
| faded_ash     | `#77716c` | line numbers            |
| urban_dust    | `#827c75` | comments                |
| dusty_sky     | `#849ba6` | functions, info         |
| sunset_coral  | `#d58c79` | keywords, match paren   |
| dried_palm    | `#a5a17d` | strings                 |
| warm_concrete | `#d4c5ac` | variables               |
| amber_glow    | `#d6ad70` | constants, search       |
| rainwater     | `#91aaa5` | types, hints            |
| heat_red      | `#d47770` | errors                  |

### Terminal colors (ANSI 0-15)

These also set the `:terminal` colors inside Neovim. Besides the named colors
above, they use these extra shades:

| Name           | Color     |
| -------------- | --------- |
| magenta        | `#b891a0` |
| bright_red     | `#e08c85` |
| bright_green   | `#b8b491` |
| bright_yellow  | `#e4bf86` |
| bright_blue    | `#9cb2bd` |
| bright_magenta | `#cda5b3` |
| bright_cyan    | `#a6bfba` |

Order: soft_black, heat_red, dried_palm, amber_glow, dusty_sky, magenta,
rainwater, warm_concrete, faded_ash, bright_red, bright_green, bright_yellow,
bright_blue, bright_magenta, bright_cyan, jeepney_cream.

### Editor roles

| Role                  | Color     | Name          |
| --------------------- | --------- | ------------- |
| background            | `#141312` | soft_black    |
| background_panel      | `#0f0e0d` |               |
| background_popup      | `#282624` | warm_black    |
| background_subtle     | `#282624` | warm_black    |
| background_cursorline | `#282624` | warm_black    |
| background_selection  | `#403536` | dusty_mauve   |
| foreground            | `#e0cba6` | jeepney_cream |
| foreground_soft       | `#d4c5ac` | warm_concrete |
| foreground_muted      | `#827c75` | urban_dust    |
| line_nr               | `#77716c` | faded_ash     |
| border                | `#514b46` |               |
| separator             | `#393633` |               |

### Diagnostics and diffs

| Role        | Color     | Name        |
| ----------- | --------- | ----------- |
| error       | `#d47770` | heat_red    |
| warning     | `#d6ad70` | amber_glow  |
| info        | `#849ba6` | dusty_sky   |
| hint        | `#91aaa5` | rainwater   |
| diff_add    | `#303b32` |             |
| diff_delete | `#493333` |             |
| diff_change | `#343941` |             |

## Extras

The `extras` folder has the same colors for other tools. Each file starts with
a comment that says where to copy it and what to add to your config.

- [Ghostty][]: `extras/ghostty/manila`
- [Rex][]: `extras/rex/manila`
- [WezTerm][]: `extras/wezterm/manila.toml` or `extras/wezterm/manila.lua`
- [tmux][]: `extras/tmux/manila.tmux`
- [git][]: `extras/git/.gitconfig`
- [delta][]: `extras/delta/manila.gitconfig`
- [fzf][] in zsh: `extras/fzf/manila.zsh`
- [eza][] in zsh: `extras/zsh/manila-eza.zsh`
- [powerlevel10k][]: `extras/zsh/manila-p10k.zsh`
- zsh-syntax-highlighting and zsh-autosuggestions:
  `extras/zsh/manila-syntax.zsh`

The git file is not sourced like the others. Copy its sections into your
`~/.gitconfig`. It colors `git status`, `git branch`, `git diff` and the
`git log --decorate` labels. git can only name the 16 terminal colors, which
follow your terminal palette and can't give manila's exact shades, so the file
uses hex and needs a truecolor terminal.

The delta file is also a gitconfig, but it is separate from the git colors so
you can use either one. Include it from your `~/.gitconfig`, where it sets delta
as the git pager and styles it with the palette's backgrounds and the same
added, removed and hunk colors as above:

```ini
[include]
  path = ~/.config/delta/manila.gitconfig
```

It highlights code with delta's `ansi` theme, which uses your terminal's 16
colors, so it needs the manila theme in your terminal, and a truecolor terminal
for the exact hex.

The fzf file sets `FZF_DEFAULT_OPTS` with the same layout options and a manila
color for every part of the picker. Source it from your `~/.zshrc`, after any
other `FZF_DEFAULT_OPTS` you set, since it appends to the variable:

```zsh
source ~/.config/fzf/manila.zsh
```

The powerlevel10k file sets the prompt colors, but not the git segment. The
default `~/.p10k.zsh` hardcodes those colors in `my_git_formatter`, so edit that
function by hand. In `~/.p10k.zsh`, replace the colors in the first block of
`my_git_formatter`, the one commented `green foreground`, with the lines in the
comment at the top of `extras/zsh/manila-p10k.zsh`. The `.gitconfig` color
settings don't affect the prompt.

[Rex] uses the same format as Ghostty, so import `extras/rex/manila` there to
use manila.

## Contributing

The extras are generated from `lua/manila/colors.lua`, so edit the palette and
never the generated files. Then run this with Neovim 0.10 or newer:

```sh
make extras
```

Run `make extras-check` to list any generated file that is out of date without
writing, and `make test` to run the tests. `make lint` runs `stylua --check`
and `lua-language-server --check`, so install both first.

The palette tables above are written by hand. A test fails if a color in
`colors.lua` is missing from this README, so update them with the palette.

## License

Released under the [Apache License 2.0](LICENSE).

[Ghostty]: https://ghostty.org
[Rex]:
  https://www.superlogical.com/updates/public-testing-beginning
[WezTerm]: https://wezterm.org
[tmux]: https://github.com/tmux/tmux
[git]: https://git-scm.com
[delta]: https://github.com/dandavison/delta
[fzf]: https://github.com/junegunn/fzf
[eza]: https://github.com/eza-community/eza
[powerlevel10k]: https://github.com/romkatv/powerlevel10k
