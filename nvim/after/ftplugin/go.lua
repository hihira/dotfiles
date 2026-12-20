vim.opt_local.shiftwidth = 8
vim.opt_local.softtabstop = 8
vim.opt_local.expandtab = false
vim.opt_local.list = false

-- Fold only functions instead of syntax blocks (if/for).
function _G.GoFoldExpr(lnum)
  local line = vim.fn.getline(lnum)
  if line:match('^%s*func%s+') then
    return '>1'
  end

  local prev_func = vim.fn.search('^\\s*func\\s\\+', 'bnW')
  if prev_func > 0 and vim.fn.indent(lnum) > vim.fn.indent(prev_func) then
    return '1'
  end

  return '0'
end

vim.opt_local.foldmethod = 'expr'
vim.opt_local.foldexpr = 'v:lua.GoFoldExpr(v:lnum)'

if vim.fn.executable('gofmt') == 1 then
  local group = vim.api.nvim_create_augroup('nvim_go_fmt', { clear = false })
  vim.api.nvim_clear_autocmds({ group = group, buffer = 0 })
  vim.api.nvim_create_autocmd('BufWritePre', {
    group = group,
    buffer = 0,
    callback = function()
      local view = vim.fn.winsaveview()
      vim.cmd('silent %!gofmt')
      vim.fn.winrestview(view)
    end,
  })
end
