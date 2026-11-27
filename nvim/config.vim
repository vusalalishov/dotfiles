let mapleader = " "
let g:netrw_keepdir = 0

set nocompatible
set noswapfile
set nobackup
set nu

set encoding=utf-8
set cursorline

set listchars=space:.,tab:>-,trail:~
set list

set ignorecase
set smartcase

filetype off
syntax on

vmap <silent> <leader>y "*y
vmap <silent> <leader>d "*d

nmap <silent> <leader>p "*p
vmap <silent> <leader>p "*p
nmap <silent> <leader>P "*P

nmap <silent> <C-j> 10j
nmap <silent> <C-k> 10k
vmap <silent> <C-j> 10j
vmap <silent> <C-k> 10k
nmap <silent> <C-x> :NvimTreeFindFileToggle<cr>

autocmd FileType make set shiftwidth=4 tabstop=4
autocmd FileType go set shiftwidth=4 tabstop=4 expandtab
autocmd FileType kotlin set shiftwidth=4 tabstop=4 expandtab
autocmd FileType java set shiftwidth=4 tabstop=4 expandtab
autocmd FileType dart set shiftwidth=2 tabstop=2 expandtab
autocmd FileType tf set shiftwidth=2 tabstop=2 expandtab
autocmd FileType typescript set shiftwidth=2 tabstop=2 expandtab
autocmd FileType lua set shiftwidth=4 tabstop=4 expandtab
autocmd FileType c set shiftwidth=4 tabstop=4 expandtab
autocmd FileType json set shiftwidth=2 tabstop=2 expandtab
autocmd FileType javascript set shiftwidth=2 tabstop=2 expandtab
autocmd FileType javascriptreact set shiftwidth=2 tabstop=2 expandtab
