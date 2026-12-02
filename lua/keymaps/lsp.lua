local M = {}
local wk = require('which-key')

local function code_action()
	vim.lsp.buf.code_action { context = { only = { 'quickfix', 'refactor', 'source' } } }
end

function M.keymaps(_, bufnr)
	local telescope = require('telescope.builtin')
	vim.keymap.set('n', '<leader>ca', code_action, { buffer = bufnr, desc = 'LSP: [C]ode [A]ction' })
	vim.keymap.set('n', 'K', vim.lsp.buf.hover, { buffer = bufnr, desc = 'LSP: Hover Documentation' })
	vim.keymap.set('i', '<C-K>', vim.lsp.buf.signature_help, { buffer = bufnr, desc = 'LSP: Signature Documentation' })

	wk.add({
		{ '<leader>l', group = '[L]SP' },
		{ '<leader>la', code_action, desc = '[C]ode [A]ction' },
		{ '<leader>lr', vim.lsp.buf.rename, desc = '[R]ename' },
		{ '<leader>ls', telescope.lsp_document_symbols, desc = 'Document [S]ymbols' },
		{ '<leader>lg', group = 'Goto' },
		{ '<leader>lgd', telescope.lsp_definitions, desc = '[G]oto [D]efinition' },
		{ '<leader>lgt', telescope.lsp_type_definitions, desc = '[T]ype Definition' },
		{ '<leader>lgr', telescope.lsp_references, desc = '[G]oto [R]eferences' },
		{ '<leader>lgI', telescope.lsp_implementations, desc = '[G]oto [I]mplementation' },
		{ '<leader>lgD', vim.lsp.buf.declaration, desc = '[G]oto [D]eclaration' },
		{ '<leader>lw', group = '[W]orkspace' },
		{ '<leader>lwa', vim.lsp.buf.add_workspace_folder, desc = '[W]orkspace [A]dd Folder' },
		{ '<leader>lwr', vim.lsp.buf.remove_workspace_folder, desc = '[W]orkspace [R]emove Folder' },
		{ '<leader>lwl', function()
			print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
		end, desc = '[W]orkspace [L]ist Folders' },
		{ '<leader>lws', telescope.lsp_dynamic_workspace_symbols, desc = '[W]orkspace [S]ymbols' },
	}, { mode = 'n', buffer = bufnr })

	vim.api.nvim_buf_create_user_command(bufnr, 'Format', function()
		vim.lsp.buf.format()
	end, { desc = 'Format current buffer with LSP' })

	vim.keymap.set({ 'x', 'n', 's' }, '<leader>fw', '<cmd>Format<cr><bar><cmd>w<cr><esc>', { buffer = bufnr })
	vim.keymap.set({ 'x', 'n', 's' }, '<leader>fW', '<cmd>Format<cr><bar><cmd>wa<cr><esc>', { buffer = bufnr })
end

return M
