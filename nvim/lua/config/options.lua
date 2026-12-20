-- Core options ported from .vimrc (plugin-dependent and Vim-only settings excluded).
-- Policy: keep only overrides from Neovim's built-in defaults.

vim.opt.fileencoding = 'utf-8'
vim.opt.fileencodings = { 'ucs-bom', 'utf-8', 'euc-jp' }

-- Defaults; override per filetype with vim.opt_local in after/ftplugin/*.lua.
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.expandtab = true
vim.opt.list = true
vim.opt.foldmethod = 'syntax'

vim.opt.ignorecase = true

-- Uses stdpath('state') .. '/undo', keeping undo files isolated under XDG_STATE_HOME.
vim.opt.undofile = true
