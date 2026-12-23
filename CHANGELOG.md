# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [0.1.0] - 2026-12-22

manila.nvim is rebuilt from the ground up as a single dark theme with a new
soft black palette.

### Added

- A single dark colorscheme: Soft Black, Urban Tropical, Humid Manila Nights.
- `on_colors` hook to retint the palette, and `on_highlights` hook to change or
  add highlight groups by name.
- Option validation in `setup()`.
- `:checkhealth manila` and `:help manila`.
- Plugin highlights for gitsigns, nvim-cmp, telescope,
  nvim-treesitter-context, nvim-dap, neotest, mason, kulala and vim-dadbod-ui.
- Generated extras for Ghostty, Rex, WezTerm, tmux, git, delta, fzf and zsh.
- Tests with mini.test, including a highlight snapshot.
- `make test`, `make lint`, `make extras` and `make extras-check`.
- GitHub Actions CI and a LuaLS configuration.

### Removed

- The day, night and noon variants and everything built for them.

[Unreleased]: https://github.com/ryanjayleyva/manila.nvim/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/ryanjayleyva/manila.nvim/releases/tag/v0.1.0
