local vim = vim
vim.g.mapleader = " "

-- plugins {{{ --

local Plug = vim.fn('plug#')
vim.call('plug#begin')

-- Basics
Plug('nvim-treesitter/nvim-treesitter', { ['do'] = ':TSUpdate' })
Plug('neovim/nvim-lspconfig')
Plug('hrsh7th/cmp-nvim-lsp')
Plug('hrsh7th/cmp-buffer')
Plug('hrsh7th/cmp-path')
Plug('hrsh7th/cmp-cmdline')
Plug('petertriho/cmp-git')
Plug('mfussenegger/nvim-lint')
Plug('hrsh7th/nvim-cmp')

Plug('nvim-lualine/lualine.nvim')
Plug('nvim-tree/nvim-web-devicons')
Plug('ludovicchabant/vim-gutentags')
Plug('Raimondi/delimitMate')
Plug('tpope/vim-abolish')
Plug('tpope/vim-commentary')
Plug('tpope/vim-endwise')
Plug('tpope/vim-fugitive')
Plug('tpope/vim-projectionist')
Plug('tpope/vim-repeat')
Plug('tpope/vim-scriptease')
Plug('tpope/vim-surround')
Plug('alvan/vim-closetag')
Plug('junegunn/vim-easy-align')
-- nvim notifications
Plug('rcarriga/nvim-notify')

-- File/Buffer Navigation
Plug('jlanzarotta/bufexplorer')
Plug('majutsushi/tagbar')
Plug('ctrlpvim/ctrlp.vim')
Plug('scrooloose/nerdtree')
Plug('Xuyuanp/nerdtree-git-plugin')
Plug('christoomey/vim-tmux-navigator')

-- Snippets
Plug('SirVer/ultisnips')
Plug('honza/vim-snippets')
Plug('quangnguyen30192/cmp-nvim-ultisnips')

-- Language-Specific Plugins
Plug('jparise/vim-graphql')
Plug('pangloss/vim-javascript')
Plug('maxmellon/vim-jsx-pretty')
Plug('TovarishFin/vim-solidity', { ['for'] = 'solidity' })
Plug('digitaltoad/vim-pug', { ['for'] = 'pug' })
Plug('neoclide/jsonc.vim')
Plug('peterhoeg/vim-qml', { ['for'] = 'qml' })
Plug('vim-python/python-syntax', { ['for'] = 'python' })
Plug('vim-ruby/vim-ruby', { ['for'] = 'ruby' })
Plug('rust-lang/rust.vim', { ['for'] = 'rust' })
Plug('ziglang/zig.vim', { ['for'] = 'zig' })
Plug('elixir-editors/vim-elixir', { ['for'] = 'elixir' })
Plug('neo4j-contrib/cypher-vim-syntax', { ['for'] = 'cypher' })

vim.call('plug#end')

-- }}} plugins --

require('plugins.cmp')
require('plugins.treesitter')

-- nvim-treesitter config {{{ --

require 'nvim-treesitter.configs'.setup {
  -- A list of parser names, or "all" (the listed parsers MUST always be installed)
  ensure_installed = {
    "c",
    "lua",
    "vim",
    "vimdoc",
    "query",
    "markdown",
    "markdown_inline",
    "python",
  },

  -- Install parsers synchronously (only applied to `ensure_installed`)
  sync_install = false,

  -- Automatically install missing parsers when entering buffer
  -- Recommendation: set to false if you don't have `tree-sitter` CLI installed locally
  auto_install = true,

  -- List of parsers to ignore installing (or "all")
  ignore_install = { "javascript", "typescript", "tmux" },

  ---- If you need to change the installation directory of the parsers (see -> Advanced Setup)
  -- parser_install_dir = "/some/path/to/store/parsers", -- Remember to run vim.opt.runtimepath:append("/some/path/to/store/parsers")!

  highlight = {
    enable = true,

    -- NOTE: these are the names of the parsers and not the filetype. (for example if you want to
    -- disable highlighting for the `tex` filetype, you need to include `latex` in this list as this is
    -- the name of the parser)
    -- list of language that will be disabled
    disable = { "c", "javascript", "python", "typescript", "tmux" },

    -- Setting this to true will run `:h syntax` and tree-sitter at the same time.
    -- Set this to `true` if you depend on 'syntax' being enabled (like for indentation).
    -- Using this option may slow down your editor, and you may see some duplicate highlights.
    -- Instead of true it can also be a list of languages
    additional_vim_regex_highlighting = false,
  },

  indent = {
    enable = true,
  },
}
-- }}} nvim-treesitter config --

require('config.statusline')

-- colorscheme initialization {{{ --
vim.g.solarized_termtrans = 1
vim.g.solarized_bold = 0
vim.opt.background = 'dark'
vim.cmd.colorscheme('solarized')
-- }}} colorscheme initialization --

-- keymappings {{{ --
vim.keymap.set('n', '<Leader>\\', function() vim.call('jml#NumberToggle') end)
vim.keymap.set('n', '<F6>', '<cmd>NerdTreeToggle<cr>')
vim.keymap.set('n', '<F8>', '<cmd>TagbarToggle<cr>')
vim.keymap.set('v', '<CR>', '<Plug>(EasyAlign)', { remap = true })
vim.keymap.set({ 'n', 'i' }, '<F12>', '<cmd>syntax sync fromstart<cr>')
vim.keymap.set({ 'n', 'x' }, 'ga', '<Plug>(EasyAlign)')
-- }}} keymappings --
