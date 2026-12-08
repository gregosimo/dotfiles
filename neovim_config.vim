"DOTFILES
"This file goes to $XDG_CONFIG_HOME/neovim/init.vim
"
call plug#begin()
" The default plugin directory will be as follows:
"   - Vim (Linux/macOS): '~/.vim/plugged'
"   - Vim (Windows): '~/vimfiles/plugged'
"   - Neovim (Linux/macOS/Windows): stdpath('data') . '/plugged'
" You can specify a custom plugin directory by passing it as the argument
"   - e.g. `call plug#begin('~/.vim/plugged')`
"   - Avoid using standard Vim directory names like 'plugin'

" Make sure you use single quotes

" Plug 'tmhedberg/SimpylFold'

" Plug 'vim-scripts/indentpython.vim'

" Plug 'Valloric/YouCompleteMe'

" Plug 'vim-syntastic/syntastic'

" Plug 'nvie/vim-flake8'

" Plug 'jnurmine/Zenburn'

" Plug 'kien/ctrlp.vim'

Plug 'tpope/vim-fugitive'

" Plug 'vim-airline/vim-airline'

Plug 'SirVer/ultisnips'

Plug 'lervag/vimtex'

Plug 'neovim/nvim-lspconfig'

Plug 'folke/tokyonight.nvim'

" Here is something tricky. Parrot.nvim is lua dependent. Let's see if
" vim-plug will work well with it.
Plug 'frankroeder/parrot.nvim'

Plug 'nvim-lua/plenary.nvim'

" I think I'll only need this plugin very sparingly.
Plug 'rickhowe/diffchar.vim'

" Slime to send commands to a neovim terminal
Plug 'jpalardy/vim-slime'

" Adding python-specific text objects
Plug 'jeetsukumaran/vim-pythonsense'

call plug#end()
" NOTE: plug#end() automatically executes the following:
" filetype plugin indent on
" syntax enable

" General Vim Configurations

" Enable folding (Added by Gregory Simonian on March 12, 2022)
set foldmethod=marker
set foldlevel=99

" Expand tabs into spaces. I like it better that way (Added by Gregory
" Simonian on February 21, 2026)
set tabstop=4
set softtabstop=4
set expandtab
set shiftwidth=4

" I find it uch more intuitive to open new vertical splits on the right side.
set splitright

" Set PEP8 indentation (Added by Gregory Simonian on March 12, 2022)
" I want .rst files to follow the same formatting as well (Added by Gregory
" Simonian on September 15, 2026).

au BufNewFile,BufRead *.py,*.rst
    \ set tabstop=4 |
    \ set softtabstop=4 |
    \ set shiftwidth=4 |
    \ set textwidth=79 |
    \ set expandtab |
    \ set autoindent |
    \ set fileformat=unix 


" Flagging unnecessary whitespace (Added by Gregory Simonian on March 12, 2022)
au BufRead,BufNewFile *.py,*.pyw,*.c,*.h match BadWhitespace /\s\+$/

" Set UTF-8 (Added by Gregory Simonian on March 12, 2022) 
set encoding=utf-8

" Make syntax highlighting pretty.
let python_highlight_all=1
syntax on

" Enable line numbers (Added by Gregory Simonian on March 12, 2022)
set nu


" Enable ctags (Added by Gregory Simonian on June 21, 2022).
" Actually, nvim-diagnostics is the better way to tags.
set tags=tags

" Set the minimum window width to be 80. This means that when a window is
" active, it will expand to be a minimum size of 80. When it is no longer
" active, it will shrink back down.
" This was actually really annoying when moving between screens with line
" wrapping. It may be worth deciding what the default should be.
" It may be worth toggling this rather than just setting it universally.
" set winwidth=80


" I often wrap long lines in text files. I think they will look nicer with
" linebreak. Added by Gregory Simonian on September 16, 2026
set wrap linebreak

" I don't think I use brackets that much, but this seems like a useful option
" to enable.
set showmatch

" Some commands need lua commands, so load a lua file.
lua require('init')

" Set a new color scheme.
colorscheme tokyonight

" Quickly cycle between the unnamed register and system clipboard.
" Good for if you forgot to press "+ when cutting or copying.
nnoremap <Leader>c :let @z=@" \| let @"=@+ \| let @+=@z<CR>

" Don't need to put this, but just want to set it explicitly to add context.
" Right now I am doing spell-checking through harper. As a result, it does not
" need to be done through vim, so I am explicitly turning it off.
set nospell

" I am setting up a dictionary to look up words (NOTE: Need to install a
" wordlist in order for it to work).
set dictionary=/usr/share/dict/american-english


" Add some abbrevs for  commonly misspelled words
" Added by Gregory Simonian on June 22, 2026. 
" Updated Aug 25, 2026
abbrev teh the
abbrev hte the

" I think smartcase would be a useful option for me. So I am enabling it.
set ignorecase smartcase

"In ChromeOS, there is a problem with passing data from the terminal to the
" OS. A workaround is to use OSC52, but I only want to use it from within
" ChromeOS. This is the best way to detect being within ChromeOS, at least
" until Baguette. 
let g:is_chromeos = executable('sommelier') || $SOMMELIER_VERSION != ''
if g:is_chromeos
    let g:clipboard = "osc52"
endif
" I only want to use the system clipboard when explicitly called.
set clipboard-=unnamed

" These seem like the helpful session options. I haven't explicitly used
" sessions yet, but I am thinking about how they could be helpful.
set sessionoptions+=options
set sessionoptions+=globals
set sessionoptions-=curdir
set sessionoptions+=sesdir

" It seems like it may be helpful to have a persistent undo file.
:set undofile

" Unmap unused commands.
" I am learning a lot of vim commands, and there are a bunch that are
" C-specific that I will probably never use. I want to explicitly unmap them
" so that I can see whether they are available to remap as something else.
" nnoremap ]/ <Nop>
" nnoremap ]* <Nop>
" nnoremap [/ <Nop>
" nnoremap [* <Nop>
" nnoremap [# <Nop>
" nnoremap ]# <Nop>


" Plugin Configurations

" UltiSnips configuration. (Added by Gregory Simonian on November 11, 2025)
let g:UltiSnipsExpandOrJumpTrigger	= '<tab>'
let g:UltiSnipsJumpBackwardTrigger	= '<s-tab>'
let g:UltiSnipsSnippetDirectories 	= [$HOME.'/.config/nvim/MySnippets']
let g:UltiSnipsEditSplit="vertical"
" VimTeX Configurations
" Select the viewer.
let g:vimtex_view_method = 'zathura'

" Select the LaTeX compiler.
let g:vimtex_compiler_method = 'latexmk'

" Select the local leader
" let maplocalleader = '\'

" Disable insert mode mapping.
" This is recommended since UltiSnips can do expansions.
" However, there is a way to integrate Ultisnips with vimTex under
" help:vimtex-imaps.
let g:vimtex_imaps_enabled = 0

" Set the target for vim-slime
" Below added by Gregory Simonian on November 5, 2026 unless otherwise stated.
let g:slime_target = "neovim"
" Also have vim-slime try to automatically select the appropriate terminal
" rather than selecting it from a menu every time. I don't think I'll have
" multiple :terminals running.
let g:slime_suggest_default = 1
" Don't have vim-slime prompt for terminals (Maybe this will end up being a
" problem, in which case I will fix it.
let g:slime_menu_config = 0
" Don't use unlisted terminals (I don't think I use them anyway, but let's
" make it explicit.
let g:slime_neovim_ignore_unlisted = 1
" Slime and IPython is having issues with multilines. Bracketed paste should
" help.
let g:slime_bracketed_paste = 1

" Resume tips

" This is a very specific mapping for job hunting, but it is helpful for
" putting excerpts from job descriptions into a LaTeX file.
autocmd BufEnter main.tex inoremap jd % JOB DESCRIPTION: <C-R>+<CR>

" I often want to copy-paste my resume into an LLM to get feedback. I will try
" to automate this by making a vim command that can locate the start and end
" of the text block and yank it to the clipboard register.
command ResumePaste /\\makecvtitle$/,/\\end{document}/-1y +
command CoverLetterPaste /^\\makelettertitle$/+2,/^\\end{document}$/-1y +

" Source work-related stuff.
let workpath = stdpath("config") .. "/work.vim"
echo workpath
if filereadable(workpath)
    execute "source" workpath
endif
