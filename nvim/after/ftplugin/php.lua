vim.opt_local.shiftwidth = 4
vim.opt_local.softtabstop = 4

vim.g.php_sql_query = 1
vim.g.php_baselib = 1
vim.g.php_htmlInStrings = 1
vim.g.php_noShortTags = 0
vim.g.php_parent_error_close = 1
vim.g.php_parent_error_open = 1
vim.g.php_folding = 1

if vim.fn.executable('php') == 1 then
  vim.opt_local.makeprg = 'php -l %'
  vim.opt_local.errorformat = '%m in %f on line %l'

  local syntax_group = vim.api.nvim_create_augroup('nvim_php_syntaxcheck', { clear = false })
  vim.api.nvim_clear_autocmds({ group = syntax_group, buffer = 0 })
  vim.api.nvim_create_autocmd('BufWritePost', {
    group = syntax_group,
    buffer = 0,
    callback = function()
      vim.cmd('silent make! -c "%" | redraw!')
    end,
  })

  local qf_group = vim.api.nvim_create_augroup('nvim_php_quickfixopen', { clear = true })
  vim.api.nvim_create_autocmd('QuickfixCmdPost', {
    group = qf_group,
    pattern = 'make',
    command = 'cw',
  })
end
