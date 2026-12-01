local M = {}
local api = require('nvim-tree.api')

function M.set_keymaps()
  local mode = { 'n', 'v' }
  vim.keymap.set(mode, '<leader>to', api.tree.toggle, { desc = '[T]oggle tree', silent = true })
  vim.keymap.set(mode, '<leader>tr', api.tree.reload, { desc = '[R]efresh tree', silent = true })
  vim.keymap.set(mode, '<leader>tg', api.tree.toggle_gitignore_filter, { desc = 'Toggle [Git] ignore filter', silent = true })
end

function M.on_attach(bufnr)
  api.config.mappings.default_on_attach(bufnr)
  vim.keymap.set('n', '=', api.tree.change_root_to_node, {
    buffer = bufnr, desc = 'Change root to node', silent = true, nowait = true,
  })
end

return M
