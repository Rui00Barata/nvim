local buf = vim.api.nvim_get_current_buf()
local group = vim.api.nvim_create_augroup('GoImportsOnSave', { clear = false })
vim.api.nvim_clear_autocmds { group = group, buffer = buf }

vim.api.nvim_create_autocmd('BufWritePre', {
	group = group,
	buffer = buf,
	desc = 'Add missing Go imports and organize them before saving',
	callback = function(args)
		local file = vim.api.nvim_buf_get_name(args.buf)
		if not file:match('%.go$') or vim.bo[args.buf].buftype ~= '' or vim.fn.executable('goimports') ~= 1 then
			return
		end

		local lines = vim.api.nvim_buf_get_lines(args.buf, 0, -1, false)
		local result = vim.system({ 'goimports', '-srcdir', file }, {
			stdin = table.concat(lines, '\n') .. '\n',
			text = true,
		}):wait(1500)

		if result.code ~= 0 then
			local detail = vim.trim(result.stderr or '')
			vim.notify('goimports: ' .. (detail ~= '' and detail or ('exit code ' .. result.code)), vim.log.levels.WARN)
			return
		end

		local updated = vim.split((result.stdout or ''):gsub('\n$', ''), '\n', { plain = true })
		if not vim.deep_equal(lines, updated) then
			vim.api.nvim_buf_set_lines(args.buf, 0, -1, false, updated)
		end
	end,
})
