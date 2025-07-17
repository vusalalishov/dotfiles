let mapleader = " "

set nocompatible
set noswapfile
set nobackup
set nu

set encoding=utf-8
set cursorline

set listchars=space:.,tab:>-,trail:~
set list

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
nmap <silent> <C-x> :Ex<cr>

autocmd FileType make set shiftwidth=4 tabstop=4
autocmd FileType go set shiftwidth=4 tabstop=4 expandtab
autocmd FileType dart set shiftwidth=2 tabstop=2 expandtab
autocmd FileType typescript set shiftwidth=2 tabstop=2 expandtab
