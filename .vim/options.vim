syntax on
filetype plugin indent on
set expandtab
set shiftwidth=4
set softtabstop=4
set tabstop=4
set number
set smartindent
set showmatch
set noshowmode
set backspace=indent,eol,start
set wrap
set mouse=a
packadd comment

" Change cursor shape based on mode
let &t_SI = "\e[6 q" " SI = Insert mode (vertical bar)
let &t_SR = "\e[4 q" " SR = Replace mode (underline)
let &t_EI = "\e[2 q" " EI = Normal mode (block)

set signcolumn=yes
set fillchars+=vert:│
set updatetime=250
set hidden
set ignorecase
set smartcase
set undofile
set scrolloff=8
set splitright
set splitbelow
set clipboard=unnamed
set incsearch
set noswapfile
set wildmenu
set cursorline

let s:undodir = has('win32') ? expand('~/vimfiles/undodir') : expand('~/.vim/undodir')
if !isdirectory(s:undodir)
    call mkdir(s:undodir, 'p')
endif
let &undodir = s:undodir
set completeopt=menuone,noinsert,noselect
