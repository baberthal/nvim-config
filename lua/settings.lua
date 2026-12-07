vim.opt.autoread = true    -- Autoread
vim.opt.belloff = 'all'    -- Don't ring the bell, yo!
vim.opt.breakindent = true -- best patch ever
vim.opt.clipboard = 'unnamedplus'
vim.opt.colorcolumn = '81'
vim.opt.completeopt:remove('preview')
vim.opt.expandtab = true      -- SPACES ALWAYS (queue flame war...)
vim.opt.exrc = true           -- Source local (i.e. project-specific) vimrc files
vim.opt.fileencoding = 'utf-8'
vim.opt.foldenable = true     -- Folding on by default
vim.opt.foldlevel = 1         -- Fold everything by default
vim.opt.foldmethod = 'marker' -- Fold by markers
vim.opt.fillchars:append({
  stl = " ", stlnc = " ", vert = "|", fold = "=", diff = "-"
})
vim.opt.history = 9999        -- big history
vim.opt.incsearch = true      -- incsearch
vim.opt.laststatus = 2        -- always show status line
vim.opt.modeline = true       -- Dangerous, but useful
vim.opt.mouse = 'nih'
vim.opt.autowrite = false     -- Don't autowrite
vim.opt.autowriteall = false  -- Don't autowrite
vim.opt.backup = false        -- Some language servers have issues with backup files
vim.opt.cursorcolumn = false  -- Don't highlight cursor column, but do highlight line
vim.opt.hlsearch = false
vim.opt.showmode = false      -- Current mode is shown in statusline
vim.opt.showmatch = false     -- So annoying
vim.opt.writebackup = false   -- Some language servers have issues with backup files
vim.opt.visualbell = false    -- Just stop with the bell already
vim.opt.number = true
vim.opt.relativenumber = true -- See jml#NumberToggle() in autoload/jml.vim
vim.opt.ruler = true          -- show cursor position
vim.opt.path:append({ "./include", "include" })

vim.opt.previewheight = 20 -- 20 rows in preview window
vim.opt.secure = true      -- Don't allow Autocommands in the project-specific vimrc
vim.opt.shiftround = true  -- Rounds up shift to nearest multiple of 'sw'
vim.opt.shiftwidth = 2     -- 2 spaces in every language
vim.opt.showbreak = ">>> "
vim.opt.showcmd = true
vim.opt.signcolumn = 'auto'
vim.opt.smartcase = true
vim.opt.softtabstop = -1 -- use 'shiftwidth'
vim.opt.spell = false
vim.opt.spelllang = 'en_us'
vim.opt.splitright = true -- Split on RHS
-- Look in .git/ for tags files as well
vim.opt.tags = { "./tags", "tags", ".git/tags", ".git/bundler.tags", ".git/stdlib.tags" }
vim.opt.termguicolors = false
vim.opt.textwidth = 80 -- Pedantic, but worth it
vim.opt.title = true   -- mess with title
-- put undo files here
vim.opt.undodir = vim.fs.normalize("~/.local/state/nvim/undo")
vim.opt.undofile = true
vim.opt.undolevels = 1000  -- persistent undo
vim.opt.undoreload = 10000 -- Undo forced reload with :e!
vim.opt.updatetime = 300   -- Having longer updatetime (default is 4000ms = 4s)
vim.opt.virtualedit = 'block'
-- WildMenu/WildIgnore
vim.opt.wildmenu = true
vim.opt.wildignore:append({
  "*.a", "*.o", "*.obj", "*.exe", "*.dll", "*.manifest",
  "*.DS_Store", "*.jpg", "*.bmp", "*.gif", "*.png", "*.jpeg",
  "*.pdf", "*.zip", "*.so", "*.dylib", "*.pyc", "*.pyo",
  "*.swp", "*.bak", "*.sw?", "*/__pycache__/*"
})
vim.opt.wildmode = "list:full"

vim.o.formatoptions = "qrn1j"
vim.o.shortmess = vim.o.shortmess .. "c"

-- RipGrep
if vim.fn.executable('rg') == 1 then
  vim.opt.grepprg = "rg --vimgrep --no-heading --color=never"
elseif vim.fn.executable('ag') == 1 then
  vim.opt.grepprg = "ag --nogroup --nocolor"
end

-- Global Variables
-- vim.g.node_host_prog = '/usr/bin/node'
vim.g.python3_host_prog = '/usr/bin/python'

vim.g.python_indent = {
  open_paren = "&sw * 2",
  nested_paren = "&sw",
  continue = "&sw"
}
vim.g.no_google_python_recursive_indent = 1
vim.g.python_highlight_all = 1

vim.g.ruby_indent_access_modifier_style = 'outdent'
vim.g.ruby_indent_assignment_style = 'variable'

-- vim.g.used_javascript_libs = ''
-- vim.g.vim_json_syntax_conceal = 0

vim.g.NERDTreeIgnore = { "\\~$", "__pycache__" }

vim.g.projectionist_heuristics = {
  ["include/*.h"] = {
    type = "header",
    skeleton = "header",
    alternate = "src/{}.cpp",
    related = { "lib/{}.cpp" },
  },
  ["lib/*.cpp"] = {
    type = "source",
    skeleton = "skel",
    alternate = "include/{}.h",
  },
  ["src/*.cpp"] = {
    type = "source",
    skeleton = "skel",
    alternate = "include/{}.h",
  },
  ["src/*.ts"] = {
    type = "source",
    skeleton = "skel",
  },
  ["*.js"] = {
    console = "node",
    start = "node .",
    template = {
      "'use strict';",
      "",
    },
  },
  ["modules/*.js"] = {
    type = "module",
    alternate = {
      "test/modules/{}.js",
      "models/{camelcase|capitalize}.js",
    }
  },
  ["models/*.js"] = {
    type = "model",
    alternate = "modules/{snakecase|hyphenate}.js",
    related = {
      "test/modules/{snakecase|hyphenate}.js",
    },
  },
  ["test/modules/*.js"] = {
    type = "test",
    start = "yarn test",
  },
}

--------------------
--  Autocommands  --
--------------------

local general = vim.api.nvim_create_augroup("jml.general", { clear = true })
vim.api.nvim_create_autocmd("InsertEnter", {
  pattern = { "*" },
  group = general,
  desc = "Toggle relative/absolute line numbers",
  callback = function()
    vim.o.relativenumber = false
  end
})
vim.api.nvim_create_autocmd({ "InsertLeave", "BufNewFile" }, {
  pattern = { "*" },
  group = general,
  desc = "Toggle relative/absolute line numbers",
  callback = function()
    vim.o.relativenumber = true
  end
})
vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = { "*" },
  group = general,
  desc = "Delete trailing whitespace on save",
  callback = function()
    local pos = vim.api.nvim_win_get_cursor(0)
    vim.api.nvim_buf_set_mark(0, '"', pos[1], pos[2], {})
    vim.cmd([[%s/\s\+$//e]])
  end
})
vim.api.nvim_create_autocmd("BufWritePost", {
  pattern = { "*" },
  group = general,
  desc = "Return cursor to previous position",
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local lcount = vim.api.nvim_buf_line_count(0)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end
})


-- TODO: these should probably be in after/ft
local ft = vim.api.nvim_create_augroup("jml.filtypes", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "coffee", "dosini" },
  group = ft,
  desc = "Set commentstring for coffee and dosini filetypes",
  callback = function()
    vim.o.commentstring = "# %s"
  end
})
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "cupl" },
  group = ft,
  desc = "Set commentstring for coffee and dosini filetypes",
  callback = function()
    vim.o.commentstring = "/* %s */"
  end
})
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "make" },
  group = ft,
  desc = "Don't expandtab in makefiles",
  callback = function()
    vim.o.expandtab = false
  end
})
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "yaml.ansible" },
  group = ft,
  desc = "Disable copilot for ansible yaml files",
  callback = function()
    vim.b.copilot_enabled = false
  end
})

local vimenter = vim.api.nvim_create_augroup("jml.vimenter", { clear = true })
vim.api.nvim_create_autocmd("VimEnter", {
  pattern = { "*" },
  group = vimenter,
  desc = "Open nerdtree when nvim is run without arguments",
  callback = function()
    if vim.fn.argc() == 0 then
      vim.cmd('NERDTree')
    end
  end
})

-- Highlight Groups
local hl = vim.api.nvim_create_augroup("jml.hl", { clear = true })
vim.api.nvim_create_autocmd("ColorScheme", {
  group = hl,
  pattern = "solarized",
  desc = "redefine default highlight groups",
  callback = function()
    vim.api.nvim_set_hl(0, "@lsp.type.property.javascript", { link = "Constant" })
    vim.api.nvim_set_hl(0, "@lsp.type.variable", {})
    vim.api.nvim_set_hl(0, "@lsp.type.parameter", {})
    vim.api.nvim_set_hl(0, "@variable.builtin", { link = "Constant" })
    vim.api.nvim_set_hl(0, "@variable.parameter.builtin", { link = "@variable.parameter" })
    vim.api.nvim_set_hl(0, "@constant.builtin", { link = "@constant" })
    vim.api.nvim_set_hl(0, "@module.builtin", { link = "@module" })
    vim.api.nvim_set_hl(0, "@type.builtin", { link = "@type" })
    vim.api.nvim_set_hl(0, "@attribute.builtin", { link = "@property" })
    vim.api.nvim_set_hl(0, "@function.builtin", { link = "@function" })
    vim.api.nvim_set_hl(0, "@constructor", { link = "Type" })
    vim.api.nvim_set_hl(0, "@punctuation", { link = "Normal" })
    vim.api.nvim_set_hl(0, "@punctuation.delimiter", { link = "Normal" })
    vim.api.nvim_set_hl(0, "@punctuation.bracket", { link = "Normal" })
    vim.api.nvim_set_hl(0, "@keyword.directive.cpp", { link = "Include" })
    vim.api.nvim_set_hl(0, "@keyword.directive.define.cpp", { link = "Include" })
    vim.api.nvim_set_hl(0, "@keyword.import", { link = "Include" })
    vim.api.nvim_set_hl(0, "@keyword.tsx", { link = "Identifier" })

    vim.api.nvim_set_hl(0, "typescriptFuncCallArg", {})
  end,
})

vim.api.nvim_set_hl(0, 'FloatBorder', { fg = '#586e75' })

-- TODO: Modify this so it only adds yaml.ansible for files under a root
-- directory that contains ansible.cfg.
vim.filetype.add({
  extension = {
    yml = function(path, bufnr)
      -- Check for ansible.cfg in current or parent directories
      local ansible_cfg = vim.fs.root(path, 'ansible.cfg')
      if ansible_cfg then
        return 'yaml.ansible'
      else
        return 'yaml'
      end
    end,
    bu = 'yaml',
    sql = function(path, bufnr)
      local dbt_project = vim.fs.root(path, 'dbt_project.yml')
      if dbt_project then
        return 'sql.jinja'
      end
      return 'sql'
    end,
    container = 'systemd',
    network = 'systemd',
    volume = 'systemd',
    ks = 'kerboscript',
  },
  pattern = {
    ['.*%.env%..*'] = 'sh',
    ['Dockerfile.*'] = 'dockerfile',
  },
  filename = {
    ['user-data'] = 'yaml',
    ['meta-data'] = 'yaml',
    ['vendor-data'] = 'yaml',
    ['network-config'] = 'yaml',
  },
})

-- vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
--   pattern = { "*.sql" },
--   group = general,
--   callback = function()
--     local current_file = vim.fn.expand("%:p")
--     if current_file:match("/models/") or current_file:match("/macros/") then
--       vim.bo.filetype = "sql.jinja"
--     end
--   end,
-- })
