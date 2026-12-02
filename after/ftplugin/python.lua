local bufnr = vim.api.nvim_get_current_buf()
local group = vim.api.nvim_create_augroup('RuffFormatOnSave', { clear = false })
vim.api.nvim_clear_autocmds({ group = group, buffer = bufnr })
vim.api.nvim_create_autocmd('BufWritePre', {
	group = group,
	buffer = bufnr,
	desc = 'Format Python with Ruff before saving',
	callback = function(args)
		if vim.bo[args.buf].filetype ~= 'python' then return end
		local clients = vim.lsp.get_clients({ bufnr = args.buf, name = 'ruff', method = 'textDocument/formatting' })
		if not clients[1] then return end
		vim.lsp.buf.format({ bufnr = args.buf, id = clients[1].id, timeout_ms = 1000 })
	end,
})
