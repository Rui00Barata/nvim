return {
	'nvim-treesitter/nvim-treesitter',
	branch = 'main',
	lazy = false,
	build = ':TSUpdate',
	dependencies = {
		{ 'nvim-treesitter/nvim-treesitter-textobjects', branch = 'main' },
	},
	config = function()
		local ts = require('nvim-treesitter')
		local languages = { 'go', 'gomod', 'gosum', 'gowork', 'lua', 'luap', 'yaml', 'dockerfile', 'c', 'sql', 'python' }
		ts.setup({ install_dir = vim.fn.stdpath('data') .. '/treesitter-main' })
		ts.install(languages)

		local enabled = {}
		for _, lang in ipairs(languages) do
			enabled[lang] = true
		end
		vim.api.nvim_create_autocmd('FileType', {
			group = vim.api.nvim_create_augroup('UserTreesitter', { clear = true }),
			callback = function(args)
				local lang = vim.treesitter.language.get_lang(args.match) or args.match
				if not enabled[lang] or not vim.treesitter.language.add(lang) then
					return
				end
				vim.treesitter.start(args.buf, lang)
				if vim.treesitter.query.get(lang, 'indents') then
					vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end
			end,
		})

		require('nvim-treesitter-textobjects').setup({
			select = { lookahead = true },
			move = { set_jumps = true },
		})
		local select = require('nvim-treesitter-textobjects.select').select_textobject
		local move = require('nvim-treesitter-textobjects.move')
		local swap = require('nvim-treesitter-textobjects.swap')
		local map = vim.keymap.set

		for lhs, capture in pairs({
			aa = '@parameter.outer', ia = '@parameter.inner',
			af = '@function.outer', ['if'] = '@function.inner',
			ac = '@class.outer', ic = '@class.inner',
		}) do
			map({ 'x', 'o' }, lhs, function() select(capture, 'textobjects') end, { desc = 'Select ' .. capture })
		end
		for method, keys in pairs({
			goto_next_start = { ']m', ']]' },
			goto_next_end = { ']M', '][' },
			goto_previous_start = { '[m', '[[' },
			goto_previous_end = { '[M', '[]' },
		}) do
			for i, lhs in ipairs(keys) do
				local capture = i == 1 and '@function.outer' or '@class.outer'
				map({ 'n', 'x', 'o' }, lhs, function() move[method](capture, 'textobjects') end,
					{ desc = method .. ' ' .. capture })
			end
		end
		map('n', '<leader>a', function() swap.swap_next('@parameter.inner') end, { desc = 'Swap with next parameter' })
		map('n', '<leader>A', function() swap.swap_previous('@parameter.inner') end, { desc = 'Swap with previous parameter' })
		map('n', '<C-Space>', 'van', { desc = 'Start node selection' })
		map('x', '<C-Space>', 'an', { desc = 'Expand node selection' })
		map('x', '<M-Space>', 'in', { desc = 'Shrink node selection' })
		map('x', '<C-s>', function() select('@local.scope', 'locals') end, { desc = 'Select local scope' })
	end,
}
