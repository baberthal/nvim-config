-- Set up nvim-cmp.
local cmp = require 'cmp'

cmp.setup({
  snippet = {
    expand = function(args)
      vim.fn["UltiSnips#Anon"](args.body) -- For `ultisnips` users.
    end,
  },
  window = {
    completion = cmp.config.window.bordered(),
    documentation = cmp.config.window.bordered(),
  },
  mapping = cmp.mapping.preset.insert({
    ['<C-g>'] = function()
      if cmp.visible_docs() then
        cmp.close_docs()
      else
        cmp.open_docs()
      end
    end,
    ['<C-b>'] = cmp.mapping.scroll_docs(-4),
    ['<C-f>'] = cmp.mapping.scroll_docs(4),
    ['<C-Space>'] = cmp.mapping.complete(),
    ['<C-e>'] = cmp.mapping.abort(),
    ['<C-y>'] = cmp.mapping.confirm({ select = true }), -- Accept currently selected item. Set `select` to `false` to only confirm explicitly selected items.
  }),
  sources = cmp.config.sources({
    { name = 'nvim_lsp' },
    { name = 'ultisnips' },
  }, {
    { name = 'buffer' },
    { name = 'path' },
  })
})

-- Set configuration for specific filetype.
cmp.setup.filetype('gitcommit', {
  sources = cmp.config.sources({
    { name = 'git' }, -- You can specify the `git` source if [you were installed it](https://github.com/petertriho/cmp-git).
  }, {
    { name = 'buffer' },
  })
})

-- Use buffer source for `/` and `?` (if you enabled `native_menu`, this won't work anymore).
cmp.setup.cmdline({ '/', '?' }, {
  mapping = cmp.mapping.preset.cmdline(),
  sources = {
    { name = 'buffer' }
  }
})

-- Use cmdline & path source for ':' (if you enabled `native_menu`, this won't work anymore).
cmp.setup.cmdline(':', {
  mapping = cmp.mapping.preset.cmdline(),
  sources = cmp.config.sources({
    { name = 'path' }
  }, {
    { name = 'cmdline' }
  })
})

-- Settings for UltiSnips snippets

vim.g.snips_author = 'J. Morgan Lieberthal'
vim.g.snips_email = 'morgan@jmorgan.org'
vim.g.snips_github = 'https://github.com/baberthal'

vim.g.ultisnips_javascript = {
  ['keyword-spacing'] = 'always',
  ['semi'] = 'always',
  ['space-before-function-paren'] = 'never',
}


local capabilities = require('cmp_nvim_lsp').default_capabilities()
vim.lsp.config('*', {
  capabilities = capabilities
})

vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('jml.lsp', {}),
  callback = function(args)
    local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
    -- Auto-format ("lint") on save.
    if not (client.name == 'ts_ls') and
        not client:supports_method('textDocument/willSaveWaitUntil')
        and client:supports_method('textDocument/formatting') then
      vim.api.nvim_create_autocmd('BufWritePre', {
        group = vim.api.nvim_create_augroup('jml.lsp', { clear = false }),
        buffer = args.buf,
        callback = function()
          vim.lsp.buf.format({ bufnr = args.buf, id = client.id, timeout_ms = 1000 })
        end,
      })
    end
  end
})

-- configure used language servers

-- c,c++
vim.lsp.config('clangd', {
  cmd = { 'clangd', '--query-driver', '/home/morgan/.platformio/packages/*' }
})
vim.lsp.enable('clangd')

-- js (work)
vim.lsp.enable('ts_ls')
local eslint_base_on_attach = vim.lsp.config.eslint.on_attach
vim.lsp.config('eslint', {
  settings = {
    codeActionOnSave = {
      enable = false,
      mode = "all",
    },
    format = false,
  },

  on_attach = function(client, bufnr)
    if not eslint_base_on_attach then return end

    -- TODO: overrideConfigFile if .eslintstylerc.js exists in root
    eslint_base_on_attach(client, bufnr)
    vim.api.nvim_create_autocmd("BufWritePre", {
      buffer = bufnr,
      command = "LspEslintFixAll",
    })

    if vim.fn.filereadable(".eslintstylerc.js") then
      client.config.settings.overrideConfigFile = ".eslintstylerc.js"
      client.notify('workspace/didChangeConfiguration', {
        settings = client.config.settings,
      })
    end
  end,
})
vim.lsp.enable('eslint')
vim.lsp.config('jsonls', {
  settings = {
    json = {
      schemas = require('schemastore').json.schemas(),
      validate = { enable = true },
    },
  },
})
vim.lsp.enable('jsonls')
-- python
vim.lsp.config('pyright', {
  settings = {
    pyright = {
      -- Using Ruff's import organizer
      disableOrganizeImports = true,
    },
    -- python = {
    --   analysis = {
    --     -- Ignore all files for analysis to exclusively use Ruff for linting
    --     ignore = { '*' },
    --   },
    -- },
  },
})
-- vim.lsp.config('ruff', {
-- })
vim.lsp.enable({ 'pyright', 'ruff' })

-- elixir
vim.lsp.config('elixirls', {
  cmd = { "/home/morgan/.local/share/elixir-ls/language_server.sh" }
})
vim.lsp.enable('elixirls')
-- rust
vim.lsp.config('rust_analyzer', {
  settings = {
    ['rust-analyzer'] = {
      cargo = {
        allTargets = false
      }
    }
  }
})
vim.lsp.enable('rust_analyzer')

-- verilog/other hdls
vim.lsp.config('verible', {
  cmd = { 'verible-verilog-ls', '--rules_config_search' },
  on_attach = function(client, bufnr)
    vim.api.nvim_create_autocmd("BufWritePre", {
      buffer = bufnr,
      callback = function(ev)
        vim.lsp.buf.format({ async = false })
      end,
    })
  end,
  -- root_dir = function(fname)
  --   return require("lspconfig.util").find_git_ancestor(fname)
  -- end
})
vim.lsp.enable('verible')

vim.lsp.config('lua_ls', {
  on_init = function(client)
    client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua, {
      runtime = {
        -- Tell the language server which version of Lua you're using
        -- (most likely LuaJIT in the case of Neovim)
        version = 'LuaJIT'
      },
      -- Make the server aware of Neovim runtime files
      workspace = {
        checkThirdParty = false,
        library = {
          vim.env.VIMRUNTIME,
          -- Depending on the usage, you might want to add additional paths here.
          "${3rd}/luv/library"
          -- "${3rd}/busted/library",
        }
        -- or pull in all of 'runtimepath'. NOTE: this is a lot slower and will cause issues when working on your own configuration (see https://github.com/neovim/nvim-lspconfig/issues/3189)
        -- library = vim.api.nvim_get_runtime_file("", true)
      }
    })
  end,
  settings = {
    Lua = {}
  }
})
vim.lsp.enable('lua_ls')

-- configure better diagnostics
vim.lsp.handlers["textDocument/publishDiagnostics"] = vim.lsp.with(
  vim.lsp.diagnostic.on_publish_diagnostics, {
    -- Disable virtual_text
    virtual_text = false,
    -- Enable signs
    signs = true,
  }
)
-- vim.lsp.handlers["textDocument/publishDiagnostics"] = vim.lsp.with(
--   vim.lsp.diagnostic.on_publish_diagnostics,
--   {
--     signs = true,
--     update_in_insert = false,
--     underline = true,
--   }
-- )
-- vim.diagnostic.open_float(0, { scope='line' })

-- configure diagnostics via nvim_lint
local lint = require('lint')
lint.linters_by_ft = {
  python = { "mypy" },
}
vim.api.nvim_create_autocmd({ "BufWritePost", "InsertLeave", "BufEnter" }, {
  callback = function()
    lint.try_lint()
  end,
})
