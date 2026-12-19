" leader key
let mapleader = " "
inoremap jk <Esc>

" Open netrw with <leader>e
let g:netrw_banner = 0
let g:netrw_winsize = 15
nnoremap <leader>e :Lexplore 15<CR>

" Move between splits
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l
