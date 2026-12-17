" This is a compromise that allows the user to copy text from the
"   terminal with the mouse and move the cursor in the command line.
" To copy to the clipboard from the document body, select the desired
"   text, press the right mouse button (RMB) to show context menu,
"   and then select 'Copy'. When using the command line, like after
"   typing ':%s/foot/bar/', use SHIFT+RMB > Copy to copy and click
"   the mouse button to position the cursor.
" Use `set mouse=nvi` to enable mouse controls and copy-paste when
"   shift is pressed.
"
set nocompatible
set encoding=utf-8

call plug#begin()

" Lista de plugins

Plug 'cocopon/iceberg.vim'
Plug 'sheerun/vim-polyglot'
Plug 'vim-airline/vim-airline'
Plug 'Yggdroot/indentLine'
Plug 'preservim/nerdtree'
Plug 'airblade/vim-gitgutter'
Plug 'Xuyuanp/nerdtree-git-plugin'
Plug 'tiagofumo/vim-nerdtree-syntax-highlight'

call plug#end()

set termguicolors

" Config del tema iceberg
set background=dark
colorscheme iceberg

" Config normal vim
set number
set relativenumber
set tabstop=4
set shiftwidth=4
set autoindent
set mouse=a

" Config para airline 
set noshowmode

let g:airline_theme = 'iceberg'
let g:airline_powerline_fonts = 1

if !exists('g:airline_symbols')
  let g:airline_symbols = {}
endif

let g:airline_left_sep = "\ue0b0"
let g:airline_left_alt_sep = "\ue0b1"
let g:airline_right_sep = "\ue0b2"
let g:airline_right_alt_sep = "\ue0b3"
let g:airline_symbols.linenr = ' '
let g:airline_symbols.maxlinenr = ''
let g:airline_symbols.colnr = ':'
let g:airline_symbols.whitespace = '!'

" Config para nerdtree
nnoremap <C-n>b :NERDTreeToggle<CR>
nnoremap <C-n>f :NERDTreeFind<CR>
nnoremap <C-n>n :NERDTreeFocus<CR>
