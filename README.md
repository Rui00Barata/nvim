# Neovim config

Personal config using lazy.nvim. Targets Neovim 0.11.3+; requires Git and ripgrep (for Telescope live grep). Mason manages language servers.

- `<leader>.` — diagnostics for the current line.
- `K` — LSP documentation.

Before merging the LSP migration: refresh its entries in `lazy-lock.json`, run `:checkhealth vim.lsp`, and test completion and the diagnostic float in a project.
