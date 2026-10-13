" ─── Core options ───
set number
set relativenumber
set tabstop=4
set shiftwidth=4
set expandtab
set nowrap
set noswapfile
set nobackup
set undofile
set clipboard=unnamedplus
set mouse=a
set ignorecase
set smartcase
set termguicolors
set splitright
set splitbelow
set timeoutlen=300
set updatetime=200
set signcolumn=yes

let mapleader = " "
nnoremap <leader>w :w<CR>
nnoremap <leader>q :quit<CR>
nnoremap <leader>x :xit<CR>
nnoremap <leader>e :Lexplore!<CR>
nnoremap <leader>ff :find
nnoremap <leader>fg :grep

" ─── Window navigation ───
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" ─── Window resize ───
nnoremap <A-h> :vertical resize -2<CR>
nnoremap <A-j> :resize -2<CR>
nnoremap <A-k> :resize +2<CR>
nnoremap <A-l> :vertical resize +2<CR>

" ─── Netrw (built-in file explorer) ───
let g:netrw_banner = 0
let g:netrw_liststyle = 3
let g:netrw_browse_split = 4
let g:netrw_altv = 1
let g:netrw_winsize = 25

" Open on the right by default
cnoreabbrev <expr> Lexplore getcmdtype() ==# ':' && getcmdline() ==# 'Lexplore' ? 'Lexplore!' : 'Lexplore'
cnoreabbrev <expr> Explore  getcmdtype() ==# ':' && getcmdline() ==# 'Explore'  ? 'Lexplore!' : 'Explore'
