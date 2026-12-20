-- Custom filetype detection ported from .vim/filetype.vim.
-- Note:
-- - *.json / .eslintrc -> javascript is omitted to preserve Neovim's built-in json detection.
-- - *Test.php (php.phpunit) and *test.js (javascript.mocha) are omitted until plugin/test integration is added.
-- - *.md and *.go are handled by Neovim's built-in filetype detection.

vim.filetype.add({
  extension = {
    tpl = 'php',
    phtml = 'php',
    sm = 'sm',
  },
})
