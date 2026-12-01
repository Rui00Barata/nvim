return {
  'folke/which-key.nvim',
  event = 'VeryLazy',
  init = function()
    vim.o.timeout = true
    vim.o.timeoutlen = 300
  end,
  opts = { spec = {
    { mode = { 'n', 'v' },
      { 'ç', group = '[C]omment' },
      { 'çc', desc = 'Toggle line [c]omment' },
      { 'çb', desc = 'Toggle [b]lock comment' },
      { '<leader>g', group = '[G]it' },
      { '<leader>s', group = '[S]earch' },
      { '<leader>t', group = 'Nvim-[T]ree' },
    },
    { '<leader>c', group = '[C]ode' },
    { '<leader>d', group = '[D]ocument' },
    { '<leader>r', group = '[R]ename' },
    { '<leader>f', group = '[F]ile Settings' },
    { '<leader>fw', '<cmd>w<cr>', desc = 'Save', silent = true },
    { '<leader>fW', '<cmd>wa<cr>', desc = 'Save all', silent = true },
    { '<leader>fq', '<cmd>q<cr>', desc = 'Quit', silent = true },
    { '<leader>fqq', '<cmd>q!<cr>', desc = 'Quit without saving', silent = true },
    { '<leader>fQ', '<cmd>qa<cr>', desc = 'Quit all', silent = true },
    { '<leader>fb', '<cmd>bd<cr>', desc = 'Close buffer', silent = true },
    { '<leader>fB', '<cmd>b!<cr>', desc = 'Close buffer without saving', silent = true },
    { '<leader>gg', function() require('neogit').open() end, desc = 'Neogit', silent = true },
    { '<leader>.', function()
      vim.diagnostic.open_float { scope = 'line', border = 'rounded', source = 'if_many' }
    end, desc = 'Show diagnostics for current line' },
  } },
}
