# Neovim config

This config uses lazy.nvim. The LSP migration targets Neovim 0.11.3 or newer; runtime verification is pending. Install Git, ripgrep for Telescope live grep, and the system tools required by Mason and Tree-sitter. Mason installs clangd, gopls, Pyright, YAML LS, Dockerfile LS, and Lua LS; it does not replace project toolchains on PATH.

## Test without replacing your config

On a Unix-like system, clone this branch into a separate config directory:

```sh
git clone --branch modernize-version2 https://github.com/Rui00Barata/nvim.git "${XDG_CONFIG_HOME:-$HOME/.config}/nvim-modernize"
NVIM_APPNAME=nvim-modernize nvim
```

Before merging, update only the LSP plugins in Lazy and commit the resulting lazy-lock.json. Do not refresh all plugins during the LSP pass. Keep the existing Tree-sitter and textobjects revisions until their migration is tested separately.

## Smoke test

- Run `:checkhealth vim.lsp` in a Go or Python project. Verify server attachment, completion, go-to-definition, and code actions.
- Put the cursor anywhere on a line with a diagnostic and press `<leader>le` in Normal mode. The floating window shows diagnostics for the entire line. `K` still shows symbol documentation.
- Open this config in Neovim and check Lua completion and diagnostics.
- Run `:Telescope find_files` and `:Telescope live_grep`.
- In a file with a Tree-sitter parser, verify highlighting, `<C-Space>` incremental selection, `af` / `if`, `]m` / `[m`, and `<leader>a` / `<leader>A`. Repeat these checks when migrating Tree-sitter and textobjects.
