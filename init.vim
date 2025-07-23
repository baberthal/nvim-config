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
"Plug 'nvim-lua/plenary.nvim'
Plug 'petertriho/cmp-git'
Plug 'mfussenegger/nvim-lint'
Plug 'hrsh7th/nvim-cmp'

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

" exec 'luafile ' . stdpath("config") . '/lua/config.lua'
lua require('plugins.cmp')
lua require('plugins.treesitter')
lua require('statusline')

"=========="
" Mappings "
"=========="
let mapleader="\<Space>"
" nnoremap <Leader>ml :AppendModeline<CR>
" nnoremap <leader>p :set paste<CR>:put *<CR>:set nopaste<CR>
" nmap <Leader>w :w<CR>
" nnoremap <leader>y "*y
" nnoremap <leader>yy "*Y
" nnoremap <Leader>] :tabnext<CR>
" nnoremap <Leader>[ :tabprevious<CR>
" V-Split with <space>|
" nnoremap <Leader><Bar> :vsplit<CR>
" nnoremap <Leader>% :split<CR>
nnoremap <silent><leader>\ :call jml#NumberToggle()<CR>

" Function Key Mappings
nnoremap <F6> :NERDTreeToggle<CR>
nmap <F8> :TagbarToggle<CR>
" Sync syntax using F12
noremap <silent><F12> <Esc>:syntax sync fromstart<CR>
inoremap <silent><F12> <C-o>:syntax sync fromstart<CR>

" Plugin Mappings
" vnoremap <silent> <CR> :EasyAlign<CR>
xmap <CR> <Plug>(EasyAlign)
" Make EasyAlign work with text objects (in visual)
" e.g. vipga -> "visual select inner paragraph, go align"
xmap ga <Plug>(EasyAlign)
" e.g. gaip -> "go align inner paragraph"
nmap ga <Plug>(EasyAlign)
" nnoremap <silent><buffer> K <Esc>:Dash <C-R><C-W><CR>

" FIXME: What the fuck does this do?
" nnoremap <silent> <C-K> <C-T>

"=============="
" Color Scheme "
"=============="

lua require('settings')

" aug JML_COLORSCHEME
"   au!
"   autocmd ColorScheme solarized :lua vim.api.nvim_set_hl(0, '@lsp.type.property', {})
"   autocmd ColorScheme solarized :lua vim.api.nvim_set_hl(0, '@lsp.type.variable', {})
"   autocmd ColorScheme solarized :lua vim.api.nvim_set_hl(0, '@lsp.type.parameter', {})
"   autocmd ColorScheme solarized :lua vim.api.nvim_set_hl(0, "@variable.builtin", { link = "Constant" })
"   autocmd ColorScheme solarized :lua vim.api.nvim_set_hl(0, "@variable.parameter.builtin", { link = "@variable.parameter" })
"   autocmd ColorScheme solarized :lua vim.api.nvim_set_hl(0, "@constant.builtin", { link = "@constant" })
"   autocmd ColorScheme solarized :lua vim.api.nvim_set_hl(0, "@module.builtin", { link = "@module" })
"   autocmd ColorScheme solarized :lua vim.api.nvim_set_hl(0, "@type.builtin", { link = "@type" })
"   autocmd ColorScheme solarized :lua vim.api.nvim_set_hl(0, "@attribute.builtin", { link = "@property" })
"   autocmd ColorScheme solarized :lua vim.api.nvim_set_hl(0, "@function.builtin", { link = "@function" })
"   autocmd ColorScheme solarized :lua vim.api.nvim_set_hl(0, "@constructor", { link = "Type" })
"   autocmd ColorScheme solarized :lua vim.api.nvim_set_hl(0, "@punctuation", { link = "Normal" })
"   autocmd ColorScheme solarized :lua vim.api.nvim_set_hl(0, "@punctuation.delimiter", { link = "Normal" })
"   autocmd ColorScheme solarized :lua vim.api.nvim_set_hl(0, "@punctuation.bracket", { link = "Normal" })
"   autocmd ColorScheme solarized :lua vim.api.nvim_set_hl(0, "@keyword.directive.cpp", { link = "Include" })
"   autocmd ColorScheme solarized :lua vim.api.nvim_set_hl(0, "@keyword.directive.define.cpp", { link = "Include" })
"   autocmd ColorScheme solarized :lua vim.api.nvim_set_hl(0, "@keyword.import", { link = "Include" })
"   autocmd ColorScheme solarized :lua vim.api.nvim_set_hl(0, "@keyword.tsx", { link = "Identifier" })
" aug END

let g:solarized_termtrans = 1
colorscheme solarized
set background=dark
" Don't show bold text (it looks a bit strange)
let g:solarized_bold = 0


"==============="
" Projectionist "
"==============="

let g:projectionist_heuristics = {
      \   "include/*.h": {
      \     "type": "header",
      \     "skeleton": "header",
      \     "alternate": "src/{}.cpp",
      \     "related": ["lib/{}.cpp"],
      \   },
      \   "lib/*.cpp": {
      \     "type": "source",
      \     "skeleton": "skel",
      \     "alternate": "include/{}.h",
      \   },
      \   "src/*.cpp": {
      \     "type": "source",
      \     "skeleton": "skel",
      \     "alternate": "include/{}.h",
      \   },
      \   "src/*.ts": {
      \     "type": "source",
      \     "skeleton": "skel",
      \   },
      \   "*.js": {
      \     "console": "node",
      \     "start": "node .",
      \     "template": [
      \       "'use strict';",
      \       "",
      \     ],
      \   },
      \   "modules/*.js": {
      \     "type": "module",
      \     "alternate": [
      \       "test/modules/{}.js",
      \       "models/{camelcase|capitalize}.js",
      \     ]
      \   },
      \   "models/*.js": {
      \     "type": "model",
      \     "alternate": "modules/{snakecase|hyphenate}.js",
      \     "related": [
      \       "test/modules/{snakecase|hyphenate}.js",
      \     ],
      \   },
      \   "test/modules/*.js": {
      \     "type": "test",
      \     "start": "yarn test",
      \   },
      \ }


" let g:terminal_ansi_colors = [
"       \ "#073642",
"       \ "#dc322f",
"       \ "#859900",
"       \ "#b58900",
"       \ "#268bd2",
"       \ "#d33682",
"       \ "#2aa198",
"       \ "#eee8d5",
"       \ "#002b36",
"       \ "#cb4b16",
"       \  "#586e75",
"       \  "#657b83",
"       \  "#839496",
"       \  "#6c71c4",
"       \  "#93a1a1",
"       \  "#fdf6e3",
"     \ ]

"=========="
" Subfiles "
"=========="

" This comes first, because it sets the most basic settings
" exec 'source ' . stdpath("config") . '/config/settings.vim'

" Please keep these in alphabetical order
exec 'source ' . stdpath("config") . '/config/autocmds.vim'
exec 'source ' . stdpath("config") . '/config/commands.vim'
exec 'source ' . stdpath("config") . '/config/highlights.vim'
exec 'source ' . stdpath("config") . '/config/plugins.vim'


" notifications
" autocmd User CocNvimInit call s:InitCoc()
" autocmd User CocDiagnosticChange call s:DiagnosticNotify()
" autocmd User CocStatusChange call s:StatusNotify()

let g:pyindent_open_paren = '&sw * 2'
let g:pyindent_nested_paren = '&sw'
let g:pyindent_continue = '&sw * 2'
let g:no_google_python_recursive_indent = 1

let g:python_highlight_all = 1

" One-Off Plugin Settings {{{ "

let g:closetag_filenames = "*.html,*.xhtml,*.xml,*.plist"

let g:js_indent_flat_switch = 1
let g:js_indent_logging = 1

let g:zig_fmt_autosave = 0

" }}} One-Off Plugin Settings "

" DoxygenToolkit Settings {{{ "
let g:DoxygenToolkit_commentType = 'C++'
let g:DoxygenToolkit_briefTag_pre = "\\brief "
let g:DoxygenToolkit_paramTag_pre = "\\param "
  let g:DoxygenToolkit_returnTag = "\\return "
" }}} DoxygenToolkit Settings "

" Ruby {{{ "
let g:ruby_indent_access_modifier_style = 'outdent'
let g:ruby_indent_assignment_style = 'variable'
let g:rubycomplete_buffer_loading = 0
let g:rubycomplete_use_bundler = 0
let g:rubycomplete_load_gemfile = 0
" }}} Ruby "

" Javascript/JSON {{{ "
let g:used_javascript_libs = ''
let g:vim_json_syntax_conceal = 0

" }}} Javascript/JSON "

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

nnoremap <leader>g :silent execute "grep! -R " . shellescape(expand("<cWORD>")) . " ."<cr>:copen<cr>

" YouCompleteMe / Ultisnips {{{ "

let g:snips_author = 'J. Morgan Lieberthal'
let g:snips_email = 'morgan@jmorgan.org'
let g:snips_github = 'https://github.com/baberthal'

" }}} YouCompleteMe / UltiSnips "

" Clang {{{ "
let g:clang_format#command = "/usr/bin/clang-format"
let g:clang_format#detect_style_file = 1
let g:clang_format#auto_format = 1
" }}} Clang "

" set signcolumn=auto

" set updatetime=300

" let g:node_host_prog = '/usr/bin/node'
" let g:python3_host_prog = '/usr/bin/python'
