-- set up tree-sitter
local parsers = {
  "javascript",
  "jinja",
  "kerboscript",
  "markdown",
  "markdown_inline",
  "python",
  "sql",
  "typescript",
  "vim",
  "vimdoc",
}

vim.api.nvim_create_autocmd('User', {
  pattern = 'TSUpdate',
  callback = function()
    require('nvim-treesitter.parsers').kerboscript = {
      install_info = {
        path = '~/projects/tree-sitter-kerboscript',
        generate = true,
        queries = 'queries',
      },
    }
  end,
})

require 'nvim-treesitter'.install(parsers)

vim.api.nvim_create_autocmd('FileType', {
  pattern = 'kerboscript',
  callback = function() vim.treesitter.start() end,
})

-- vim.api.nvim_create_autocmd('FileType', {
--   pattern = parsers,

--   callback = function()
--     -- syntax highlighting, provided by Neovim
--     vim.treesitter.start()
--     -- folds, provided by Neovim
--     -- vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
--     -- vim.wo.foldmethod = 'expr'
--     -- indentation, provided by nvim-treesitter
--     vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
--   end,
-- })
