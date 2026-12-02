require("config.options")
vim.hl.priorities.semantic_tokens = vim.hl.priorities.treesitter - 10
require("config.lazy")

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
