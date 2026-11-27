" General
set nocompatible
set background=dark
syntax enable
filetype plugin indent on
set number
set scrolloff=15
set backspace=indent,eol,start
set fillchars=eob:\

" Search
set hlsearch
set incsearch
set ignorecase
set smartcase

" Indentation
set tabstop=4
set shiftwidth=4
set autoindent
augroup local_indent
	autocmd!
	autocmd FileType yaml setlocal tabstop=2 softtabstop=2 shiftwidth=2 expandtab
augroup END

" Key bindings
let mapleader = " "
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>
nnoremap <silent> <leader>n :nohlsearch<CR>

" Split windows
set splitbelow
set splitright
nnoremap <leader>h <C-w>h
nnoremap <leader>j <C-w>j
nnoremap <leader>k <C-w>k
nnoremap <leader>l <C-w>l

" Netrw
let g:netrw_banner = 0
let g:netrw_liststyle = 3
let g:netrw_winsize = 30
let g:netrw_browse_split = 4
let g:netrw_altv = 1
nnoremap <leader>e :Lexplore<CR>

" Clipboard: keep vim registers independent from the system clipboard.
" On the local Mac, mirror ordinary yanks (not deletes) to pbcopy.
" Paste from the Mac clipboard with Cmd+V in Insert mode.
if executable('pbcopy') && empty($SSH_CONNECTION) && exists('##TextYankPost')
	function! s:CopyYankToClipboard() abort
		if v:event.operator ==# 'y' && empty(v:event.regname)
			let text = join(v:event.regcontents, "\n")
			if v:event.regtype ==# 'V'
				let text .= "\n"
			endif
			call system('pbcopy', text)
		endif
	endfunction
	augroup local_clipboard
		autocmd!
		autocmd TextYankPost * call <SID>CopyYankToClipboard()
	augroup END
endif
