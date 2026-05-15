require('mason').setup()

require('mason-lspconfig').setup({
  ensure_installed = { "omnisharp" },
})


local lspgroup = vim.api.nvim_create_augroup('jml.lsp', { clear = true })
-- Auto-format on save for LSP clients that support formatting
vim.api.nvim_create_autocmd('LspAttach', {
  group = lspgroup,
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

vim.lsp.enable('ansiblels')

vim.lsp.config('clangd', {
  cmd = { 'clangd', '--query-driver', '/home/morgan/.platformio/packages/*' }
})
vim.lsp.enable('clangd')

vim.lsp.config('elixirls', {
  cmd = { "/home/morgan/.local/share/elixir-ls/language_server.sh" }
})
vim.lsp.enable('elixirls')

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
-- vim.lsp.enable('eslint')
vim.lsp.enable('gopls')
vim.lsp.enable('helm_ls')

vim.lsp.config('jsonls', {
  settings = {
    json = {
      schemas = require('schemastore').json.schemas(),
      validate = { enable = true },
    },
  },
})
vim.lsp.enable('jsonls')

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

vim.lsp.config('pyright', {
  settings = {
    pyright = {
      -- Using Ruff's import organizer
      disableOrganizeImports = true,
    },
  },
})
vim.lsp.enable('pyright')

vim.lsp.enable('ruff')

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

vim.lsp.enable('ts_ls')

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
})
vim.lsp.enable('verible')

local yamlls_filetypes = vim.lsp.config.yamlls.filetypes or { "yaml" }
table.insert(yamlls_filetypes, "yaml.ansible")
vim.lsp.config('yamlls', {
  filetypes = yamlls_filetypes,
  settings = {
    redhat = {
      telemetry = {
        enabled = false,
      },
    },
    yaml = {
      format = {
        enable = true,
      },
      schemaStore = {
        enable = false,
        url = "",
      },
      schemas = require 'schemastore'.yaml.schemas(),
    },
  },
})
vim.lsp.enable('yamlls')

-- configure better diagnostics
-- TODO: this api is deprecated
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
