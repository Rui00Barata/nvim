local M = {}
local tbi = require('telescope.builtin')

local function live_grep_git_root()
  local cwd = vim.fn.getcwd()
  local file = vim.api.nvim_buf_get_name(0)
  local dir = file == '' and cwd or vim.fn.fnamemodify(file, ':h')
  local root = vim.fn.systemlist({ 'git', '-C', dir, 'rev-parse', '--show-toplevel' })[1]
  if vim.v.shell_error ~= 0 or not root then
    print('Not a git repository. Searching on current working directory')
    root = cwd
  end
  tbi.live_grep { search_dirs = { root } }
end

function M.keymaps()
  require('which-key').add {
    silent = true,
    { '<leader>sf', group = '+[F]iles' },
    { '<leader>sf<Space>', tbi.buffers, desc = 'Show open buffers' },
    { '<leader>sfr', tbi.oldfiles, desc = '[R]ecently opened files' },
    { '<leader>sff', tbi.find_files, desc = '[F]iles in Directory' },
    { '<leader>sfg', tbi.git_files, desc = 'Search [G]it files' },
    { '<leader>sg', group = '+[G]rep' },
    { '<leader>sgf', function()
      tbi.current_buffer_fuzzy_find(require('telescope.themes').get_dropdown {
        winblend = 10, previewer = false,
      })
    end, desc = 'Search in current [f]ile' },
    { '<leader>sgo', function()
      tbi.live_grep { grep_open_files = true, prompt_title = 'Live Grep in Open Files' }
    end, desc = 'Search in [O]pen files' },
    { '<leader>sgt', tbi.builtin, desc = 'Search [T]elescope' },
    { '<leader>sgh', tbi.help_tags, desc = 'Search [H]elp' },
    { '<leader>sgw', tbi.grep_string, mode = { 'n', 'v' }, desc = 'Search [W]ord' },
    { '<leader>sgd', tbi.live_grep, desc = 'Search in Working [D]irectory' },
    { '<leader>sgg', live_grep_git_root, desc = 'Search in [G]it files' },
    { '<leader>sgl', tbi.diagnostics, desc = 'Search [L]SP diagnostics' },
    { '<leader>sgr', tbi.resume, desc = 'Search [R]esume' },
  }
end

return M
