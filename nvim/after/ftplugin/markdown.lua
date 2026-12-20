vim.opt_local.shiftwidth = 4
vim.opt_local.list = false

local function heading_level(lnum)
  local hashes = vim.fn.getline(lnum):match('^#+')
  return hashes and #hashes or 0
end

function _G.MarkdownFold(lnum)
  local head = heading_level(lnum)
  if head > 0 then
    return tostring(head)
  end

  if lnum ~= vim.fn.line('$') then
    local next_head = heading_level(lnum + 1)
    if next_head > 0 then
      return '<' .. next_head
    end
  end

  return '='
end

vim.opt_local.foldmethod = 'expr'
vim.opt_local.foldexpr = 'v:lua.MarkdownFold(v:lnum)'
