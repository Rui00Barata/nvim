return {
	'github/copilot.vim',
	enabled = function() return vim.env.NVIM_COPILOT == '1' end,
	init = function()
		vim.g.copilot_no_tab_map = true
		vim.keymap.set('i', '<M-l>', 'copilot#Accept("")', { expr = true, replace_keycodes = false, desc = 'Accept Copilot suggestion' })
	end,
}
