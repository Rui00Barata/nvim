vim.keymap.set('n', '<leader>.', function()
	vim.diagnostic.open_float { scope = 'line', border = 'rounded', source = 'if_many' }
end, { desc = 'Show diagnostics for current line' })
