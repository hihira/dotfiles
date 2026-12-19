" vint: -ProhibitEncodingOptionAfterScriptEncoding
set encoding=utf-8
scriptencoding utf-8
" vint: +ProhibitEncodingOptionAfterScriptEncoding
" ref. https://github.com/Vimjas/vint/issues/363

" vim-plug setup
call plug#begin('~/.vim/plugged')
if filereadable(expand('~/.vimrc.bundle'))
  source ~/.vimrc.bundle
endif
call plug#end()

set fileencoding=utf8
set fileencodings=ucs-bom,utf8,euc-jp

" この設定は default で ftplugin での override を想定
setglobal shiftwidth=2 tabstop=2 softtabstop=2 expandtab list wrap foldmethod=syntax

"set number
"set smartindent
set ignorecase
set hlsearch

"最下ウィンドウにいつステータス行が表示されるかを設定する
"  0: 全く表示しない
"  1: ウィンドウの数が2以上のときのみ表示
"  2: 常に表示
set laststatus=2

"statuslineに文字コードと改行文字を表示する
"lightlineでoverrideされるのでコメントアウト
"set statusline=%<%f%=%h%w%y%{'['.(&fenc!=''?&fenc:&enc).']['.&ff.']'}%9(\ %m%r\ %)[%4v][%12(\ %5l/%5L%)]
set noshowmode
let g:lightline = {
  \ 'active': {
  \   'left': [ [ 'mode', 'paste' ],
  \             [ 'gitbranch', 'readonly', 'filename', 'modified' ] ],
  \   'right': [ [ 'lineinfo' ],
  \              [ 'percent' ],
  \              [ 'filetype', 'fileencoding', 'fileformat' ] ]
  \ },
  \ 'component_function': {
  \   'gitbranch': 'FugitiveHead'
  \ },
  \ }


"256色
set t_Co=256
set background=dark
"colorscheme hybrid

"タブページの設定 >= v7
"いつタブページのラベルを表示するかを指定する
"  0: 表示しない
"  1: 2個以上のタブページがあるときのみ表示
"  2: 常に表示
set showtabline=1

"コマンド入力時にTabを押すと補完メニューを表示する
set wildmenu

"set undodir=~/var/vim/undo
"set backupdir=~/var/vim/tmp

" Disable netrw.vim. Use vimfiler.
let g:loaded_netrwPlugin = 1
let g:vimfiler_as_default_explorer = 1

let $VIM_CACHE_DIR = expand('~/.cache/vim')
" アンドゥの履歴をファイルに保存し、Vim を一度終了したとしてもアンドゥやリドゥを行えるようにする
" 開いた時に前回保存時と内容が違う場合はリセットされる
if has('persistent_undo')
  set undofile
  if !isdirectory($VIM_CACHE_DIR.'/undo')
    call mkdir($VIM_CACHE_DIR.'/undo', 'p')
  endif
  set undodir=$VIM_CACHE_DIR/undo
endif

if filereadable(expand('~/.vimrc.unite'))
  source ~/.vimrc.unite
endif

if filereadable(expand('~/.vimrc.shell'))
  source ~/.vimrc.shell
endif

if filereadable(expand('~/.vimrc.local'))
  source ~/.vimrc.local
endif

if !exists('g:quickrun_config')
  let g:quickrun_config = {}
endif

let g:quickrun_config['_'] = {
\ 'runner'                                 : 'vimproc',
\ 'runner/vimproc/updatetime'              : 50,
\ 'outputter'                              : 'multi:buffer:quickfix',
\ 'outputter/buffer/split'                 : 'botright 8sp',
\ 'hook/close_quickfix/enable_hook_loaded' : 1,
\ 'hook/close_quickfix/enable_success'     : 1,
\ 'hook/close_buffer/enable_failure'       : 1,
\}

let g:quickrun_no_default_key_mappings = 1
nnoremap \r :write<CR>:QuickRun -mode n<CR>
xnoremap \r :<C-U>write<CR>gv:QuickRun -mode v<CR>

" syntastic
"let g:syntastic_mode_map = {
"  \ 'mode': 'active',
"  \ 'active_filetypes': ['php']
"  \}
"let g:syntastic_auto_loc_list = 0
"let g:syntastic_php_checkers = ['phpcs']
"let g:syntastic_php_phpcs_args='--standard=psr2'

" Change cursor shape in different modes for iTerm2
" http://vim.wikia.com/wiki/Change_cursor_shape_in_different_modes
let &t_SI = "\<Esc>]50;CursorShape=1\x7"
let &t_SR = "\<Esc>]50;CursorShape=2\x7"
let &t_EI = "\<Esc>]50;CursorShape=0\x7"

" fzf key mappings
nnoremap <C-p> :Files<CR>
nnoremap <C-b> :Buffers<CR>
nnoremap <C-h> :History<CR>
