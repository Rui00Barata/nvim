local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
local lazy_override = vim.env.LAZY
if lazy_override and lazy_override ~= '' then
	lazypath = lazy_override
elseif not vim.uv.fs_stat(lazypath) then
	local output = vim.fn.system {
		'git', 'clone', '--filter=blob:none', '--branch=stable',
		'https://github.com/folke/lazy.nvim.git', lazypath,
	}
	if vim.v.shell_error ~= 0 then
		error('Failed to bootstrap lazy.nvim:\n' .. output)
	end
end

vim.opt.rtp:prepend(lazypath)
require('lazy').setup('plugins')
require('config.keymaps')
require('config.autocmds')
require('config.diagnostics')
