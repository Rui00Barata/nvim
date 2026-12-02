return {
	'github/copilot.vim',
	enabled = function() return vim.env.NVIM_COPILOT == '1' end,
	init = function()
		local url = vim.env.NVIM_COPILOT_AUTH_URL
		if url and url ~= '' then
			vim.g.copilot_auth_provider_url = url
		end
		vim.g.copilot_no_tab_map = true
		vim.keymap.set('i', '<M-l>', 'copilot#Accept("")', { expr = true, replace_keycodes = false, desc = 'Accept Copilot suggestion' })
	end,
}
