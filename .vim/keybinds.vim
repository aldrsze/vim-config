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

" FZF keymaps
" Find files
nnoremap <leader>ff :Files<CR>
" Recent files
nnoremap <leader>fo :History<CR>
" Open buffers
nnoremap <leader>fb :Buffers<CR>
" Quickfix list
nnoremap <leader>fq :Clist<CR>
" Help tags
nnoremap <leader>fh :Helptags<CR>
" Grep word under cursor
nnoremap <leader>fs :Rg <C-r><C-w><CR>
" Grep prompt
nnoremap <leader>fg :Rg<Space>
" Grep current filename
nnoremap <leader>fc :execute 'Rg ' . expand('%:t:r')<CR>
" Find files in vim config
nnoremap <leader>fi :Files ~/.vim<CR>

" Close fzf with q
autocmd FileType fzf tnoremap <buffer> q <C-c>
" Move down in fzf
autocmd FileType fzf tnoremap <buffer> <C-j> <Down>
" Move up in fzf
autocmd FileType fzf tnoremap <buffer> <C-k> <Up>
" Move left in fzf query
autocmd FileType fzf tnoremap <buffer> <C-h> <Left>
" Move right in fzf query
autocmd FileType fzf tnoremap <buffer> <C-l> <Right>

" LSP keymaps
" Go to definition
nnoremap gd :LspGotoDefinition<CR>
" Show references
nnoremap gr :LspShowReferences<CR>
" Hover docs
nnoremap K  :LspHover<CR>
" Show current line diagnostic
nnoremap gl :LspDiag current<CR>
" Next diagnostic
nnoremap <leader>nd :LspDiag next \| LspDiag current<CR>
" Previous diagnostic
nnoremap <leader>pd :LspDiag prev \| LspDiag current<CR>
" Trigger LSP completion
inoremap <silent> <C-Space> <C-x><C-o>

" Git keymaps
" Git status (fugitive)
nnoremap <leader>gs :Git<CR>
" Preview git hunk
nnoremap <leader>gp :GitGutterPreviewHunk<CR>
" Revert git hunk
nnoremap <leader>gr :GitGutterUndoHunk<CR>
