let mapleader = ","

nnoremap <leader>ev :vsplit $MYVIMRC<CR>
nnoremap <leader>sv :so $MYVIMRC<CR>
inoremap jk <Esc>
vnoremap jk <Esc>
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>

iabbrev @@ g1enyy0ung@gmail.com

set number
set relativenumber
set numberwidth=1
set shiftround

set background=dark

if empty(globpath(&runtimepath, 'autoload/plug.vim'))
  finish
endif

call plug#begin()

Plug 'morhetz/gruvbox'
Plug 'vim-airline/vim-airline'
Plug 'airblade/vim-gitgutter'
Plug 'elzr/vim-json'

call plug#end()

if !empty(globpath(&runtimepath, 'colors/gruvbox.vim'))
  colorscheme gruvbox
endif
