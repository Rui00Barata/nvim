local servers = { 'clangd', 'gopls', 'pyright', 'ruff', 'yamlls', 'dockerls', 'lua_ls' }

return {
	'neovim/nvim-lspconfig',
	dependencies = {
		{ 'mason-org/mason.nvim', version = '^2.0.0', opts = {} },
		{ 'mason-org/mason-lspconfig.nvim', version = '^2.0.0' },
		{ 'j-hui/fidget.nvim', opts = {} },
		{ 'folke/lazydev.nvim', ft = 'lua', opts = {} },
		'hrsh7th/cmp-nvim-lsp',
	},
	config = function()
		vim.lsp.config('*', { capabilities = require('cmp_nvim_lsp').default_capabilities() })
		vim.lsp.config('pyright', {
			settings = { pyright = { disableOrganizeImports = true } },
		})
		vim.lsp.config('lua_ls', {
			settings = { Lua = {
				workspace = { checkThirdParty = false },
				telemetry = { enable = false },
				diagnostics = { disable = { 'missing-fields' } },
			} },
		})

		vim.api.nvim_create_autocmd('LspAttach', {
			group = vim.api.nvim_create_augroup('UserLspMappings', { clear = true }),
			callback = function(args)
				local client = vim.lsp.get_client_by_id(args.data.client_id)
				if client and client.name == 'ruff' then
					client.server_capabilities.hoverProvider = false
				end
				if not vim.b[args.buf].user_lsp_mappings then
					require('keymaps.lsp').keymaps(nil, args.buf)
					vim.b[args.buf].user_lsp_mappings = true
				end
			end,
		})

		require('mason-lspconfig').setup {
			ensure_installed = servers,
			automatic_enable = servers,
		}
	end,
}
