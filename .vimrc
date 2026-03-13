
" change leader key to , (from \)
let mapleader=","

set autoindent
set smartindent

set tabstop=4
set shiftwidth=2

" spaces to tab
set expandtab

set showmatch	" highlight matching [{()}]
set incsearch	" search as characters are entered
set hlsearch	" highlight matches
nnoremap <silent> <CR> :noh<CR><CR> " unhighlight current match after pressing 'enter'

set cursorline	" highlight current line
hi CursorLine cterm=NONE ctermbg=darkred ctermfg=black
hi CursorLineNr cterm=NONE ctermbg=darkred ctermfg=black
hi Search cterm=NONE ctermbg=73 ctermfg=white

" disable beeping
set vb t_vb=

set number		" show line numbers
syntax on

set encoding=utf-8
set showcmd	" show command in bottom bar
set visualbell

" make search case-insensitive, unless I type case
set ignorecase
set smartcase
" default to global substitution
set gdefault

" very magic searching
nnoremap / /\v
vnoremap / /\v

" autosave when switch focus
au FocusLost * :wa

" call out to python to pretty-print json
com! FormatJSON %!python3 -m json.tool

" move to beginning / end of line
nnoremap B ^
nnoremap E $
" turn $ and ^ to no-op
nnoremap $ <nop>
nnoremap ^ <nop>

" helpful for nerdcommenter plugin - figures out the appropriate comment type
filetype plugin on

call plug#begin()
Plug 'scrooloose/nerdcommenter' "https://github.com/scrooloose/nerdcommenter
Plug 'vim-airline/vim-airline' "https://github.com/vim-airline/vim-airline
Plug 'junegunn/goyo.vim' "https://github.com/junegunn/goyo.vim
"Plug 'masukomi/vim-markdown-folding' "https://github.com/masukomi/vim-markdown-folding
Plug 'hashivim/vim-terraform' "https://github.com/hashivim/vim-terraform
Plug 'tpope/vim-fugitive' "https://github.com/tpope/vim-fugitive
Plug 'shumphrey/fugitive-gitlab.vim' "https://gitlab.com/shumphrey/fugitive-gitlab.vim
Plug 'dense-analysis/ale' "https://github.com/dense-analysis/ale
call plug#end()

" configure fugitive-gitlab
let g:fugitive_gitlab_domains = ['https://gitlab.cf.twosigma.com']

" goyo enter/leave settings
function! s:goyo_enter()
	highlight Normal ctermbg=Gray
	highlight Normal ctermfg=Black
	set cursorline!
	set wrap
	set linebreak
endfunction
function! s:goyo_leave()
	set cursorline " highlight current line
	hi CursorLine cterm=NONE ctermbg=darkred ctermfg=white
	hi Search cterm=NONE ctermbg=73 ctermfg=white
endfunction
autocmd! User GoyoEnter nested call <SID>goyo_enter()
autocmd! User GoyoLeave nested call <SID>goyo_leave()

" ProseMode, adapted from https://statico.github.io/vim3.html
command! ProseMode call goyo#execute(0, [])
nmap <Leader>p :ProseMode<CR>

set laststatus=2
" if we're using airline, we don't need to display the current mode anymore
set noshowmode

let g:ale_fixers = {
\ '*': ['remove_trailing_lines', 'trim_whitespace'],
\ 'python': ['pyflyby', 'ruff', 'ruff_format'],
\}

let g:ale_fix_on_save = 1

" don't choke on typescript
autocmd FileType typescript,typescriptreact syntax off
autocmd Syntax typescript,typescriptreact syntax off
