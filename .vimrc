" === Display ===
set number
set relativenumber
syntax on
set cursorline
set showcmd
set showmode
set laststatus=2
set ruler

" === Indentation ===
set tabstop=4
set shiftwidth=4
set expandtab
set autoindent
set smartindent
filetype plugin indent on

" === Search ===
set hlsearch
set incsearch
set ignorecase
set smartcase

" === Behavior ===
set backspace=indent,eol,start
set scrolloff=8
set sidescrolloff=8
set wildmenu
set wildmode=longest:full,full
set mouse=a
set clipboard=unnamedplus
set hidden
set confirm
set updatetime=300

" === No junk files ===
set noswapfile
set nobackup
set nowritebackup
set undofile
set undodir=~/.vim/undodir

" === Splits ===
set splitbelow
set splitright

" === Whitespace visibility ===
set list
set listchars=tab:▸\ ,trail:·,extends:›,precedes:‹

" === Keymaps ===
let mapleader=" "
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>
nnoremap <leader>h :nohlsearch<CR>
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l
vnoremap J :m '>+1<CR>gv=gv
vnoremap K :m '<-2<CR>gv=gv
