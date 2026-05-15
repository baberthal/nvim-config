-- set up tree-sitter
local parsers = {
  "javascript",
  "jinja",
  "markdown",
  "markdown_inline",
  "python",
  "sql",
  "typescript",
  "vim",
  "vimdoc",
}

require 'nvim-treesitter'.install(parsers)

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
