"
" This is my personal and very opinionated init.vim. I don't recommend you copy
" it, just use what you want (and understand, but I'm not here to lecture).
"
" If you find an obvious mistake / typo, I can be found around the internet as
" `@baberthal` (twitter, github) or at <j.morgan.lieberthal@gmail.com>.
"

"============="
" Basic Setup "
"============="
lua vim.g.mapleader = " "


"========="
" Plugins "
"========="

call plug#begin()

"
" Basics
"
Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}
Plug 'neovim/nvim-lspconfig'
Plug 'hrsh7th/cmp-nvim-lsp'
Plug 'hrsh7th/cmp-buffer'
Plug 'hrsh7th/cmp-path'
Plug 'hrsh7th/cmp-cmdline'
Plug 'nvim-lua/plenary.nvim'
Plug 'petertriho/cmp-git'
Plug 'mfussenegger/nvim-lint'
Plug 'hrsh7th/nvim-cmp'
Plug 'b0o/schemastore.nvim'
Plug 'lbrayner/vim-rzip'
Plug 'mason-org/mason.nvim', { 'branch': 'main' }
Plug 'mason-org/mason-lspconfig.nvim', { 'branch': 'main' }
" Plug 'github/copilot.vim'
" Plug 'olimorris/codecompanion.nvim', { 'tag': 'v17.33.0' }
" Plug 'ravitemer/mcphub.nvim', { 'do': 'npm i -g --prefix ~/.local mcp-hub@latest' }

Plug 'nvim-lualine/lualine.nvim'
Plug 'nvim-tree/nvim-web-devicons'

Plug 'ludovicchabant/vim-gutentags'
Plug 'Raimondi/delimitMate'
Plug 'tpope/vim-abolish'
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-endwise'
Plug 'tpope/vim-fugitive'
Plug 'tpope/vim-projectionist'
Plug 'tpope/vim-repeat'
Plug 'tpope/vim-scriptease'
Plug 'tpope/vim-surround'
Plug 'alvan/vim-closetag'
Plug 'junegunn/vim-easy-align'
" nvim notifications
Plug 'rcarriga/nvim-notify'

"
" File/Buffer Navigation
"
Plug 'jlanzarotta/bufexplorer'
Plug 'majutsushi/tagbar'
Plug 'ctrlpvim/ctrlp.vim'
" Plug 'nixprime/cpsm', { 'do': './install.sh' } " Make sure the install script works!
Plug 'scrooloose/nerdtree'
Plug 'Xuyuanp/nerdtree-git-plugin'
Plug 'christoomey/vim-tmux-navigator'

"
" Snippets
"
Plug 'SirVer/ultisnips'
Plug 'honza/vim-snippets'
Plug 'quangnguyen30192/cmp-nvim-ultisnips'

"
" Language-Specific Plugins
"
Plug 'jparise/vim-graphql'
Plug 'pangloss/vim-javascript'
Plug 'maxmellon/vim-jsx-pretty'
" FIXME: Still needed with nvim.lsp?
" Plug 'jackguo380/vim-lsp-cxx-highlight'
Plug 'TovarishFin/vim-solidity'
Plug 'digitaltoad/vim-pug'
Plug 'neoclide/jsonc.vim'
Plug 'peterhoeg/vim-qml'
Plug 'vim-python/python-syntax', { 'for': 'python' }
Plug 'vim-ruby/vim-ruby', { 'for': 'ruby' }
Plug 'rust-lang/rust.vim', { 'for': 'rust' }
Plug 'ziglang/zig.vim', { 'for': 'zig' }
Plug 'elixir-editors/vim-elixir'
Plug 'neo4j-contrib/cypher-vim-syntax', { 'for': 'cypher' }

call plug#end()

"========================"
"  Additional Lua Setup / nvim notify "
"========================"

lua require('settings')
lua require('statusline')
lua require('mappings')

" exec 'luafile ' . stdpath("config") . '/lua/config.lua'
" lua require('plugins.codecompanion')
lua require('plugins.lsp')
lua require('plugins.cmp')
lua require('plugins.treesitter')


"=============="
" Color Scheme "
"=============="

lua <<EOF
vim.g.solarized_termtrans = 1
vim.g.solarized_bold = 0
vim.opt.background = 'dark'
vim.cmd.colorscheme('solarized')
EOF
" let g:solarized_termtrans = 1
" colorscheme solarized
" set background=dark
" " Don't show bold text (it looks a bit strange)
" let g:solarized_bold = 0


" Please keep these in alphabetical order
exec 'source ' . stdpath("config") . '/config/commands.vim'
exec 'source ' . stdpath("config") . '/config/highlights.vim'
exec 'source ' . stdpath("config") . '/config/plugins.vim'


" notifications
" autocmd User CocNvimInit call s:InitCoc()
" autocmd User CocDiagnosticChange call s:DiagnosticNotify()
" autocmd User CocStatusChange call s:StatusNotify()

" let g:pyindent_open_paren = '&sw * 2'
" let g:pyindent_nested_paren = '&sw'
" let g:pyindent_continue = '&sw * 2'
" let g:no_google_python_recursive_indent = 1


" One-Off Plugin Settings {{{ "

let g:closetag_filenames = "*.html,*.xhtml,*.xml,*.plist"

let g:js_indent_flat_switch = 1
let g:js_indent_logging = 1

let g:zig_fmt_autosave = 0

" }}} One-Off Plugin Settings "

" DoxygenToolkit Settings {{{ "
" let g:DoxygenToolkit_commentType = 'C++'
" let g:DoxygenToolkit_briefTag_pre = "\\brief "
" let g:DoxygenToolkit_paramTag_pre = "\\param "
"   let g:DoxygenToolkit_returnTag = "\\return "
" }}} DoxygenToolkit Settings "

" Ruby {{{ "
" let g:ruby_indent_access_modifier_style = 'outdent'
" let g:ruby_indent_assignment_style = 'variable'
" }}} Ruby "

" User-Defined Functions {{{ "

fun! FindConfig(prefix, what, where)
  let cfg = findfile(a:what, escape(a:where, ' ') . ';')
  return cfg !=# '' ? ' ' . a:prefix . ' ' . shellescape(cfg) : ''
endf

function! SynStack()
  if !exists("*synstack")
    return
  endif
  echo map(synstack(line('.'), col('.')), 'synIDattr(v:val, "name")')
endfunction

"
" }}} User-Defined Functions "

" Vim-Tmux-Navigator {{{ "
" let g:tmux_navigator_no_mappings = 1
" nnoremap <silent> <C-h> :TmuxNavigateLeft<cr>
" nnoremap <silent> <C-j> :TmuxNavigateDown<cr>
" nnoremap <silent> <C-k> :TmuxNavigateUp<cr>
" nnoremap <silent> <C-l> :TmuxNavigateRight<cr>
" nnoremap <silent> <C-\> :TmuxNavigatePrevious<cr>

" }}} Vim-Tmux-Navigator "

" YouCompleteMe / Ultisnips {{{ "

" let g:snips_author = 'J. Morgan Lieberthal'
" let g:snips_email = 'morgan@jmorgan.org'
" let g:snips_github = 'https://github.com/baberthal'

" }}} YouCompleteMe / UltiSnips "

" Clang {{{ "
" let g:clang_format#command = "/usr/bin/clang-format"
" let g:clang_format#detect_style_file = 1
" let g:clang_format#auto_format = 1
" }}} Clang "

" set signcolumn=auto

" set updatetime=300

" let g:node_host_prog = '/usr/bin/node'
" let g:python3_host_prog = '/usr/bin/python'
