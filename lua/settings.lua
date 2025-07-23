-- Autoread
vim.opt.autoread = true
-- Don't ring the bell, yo!
vim.opt.belloff = 'all'
-- best patch ever
vim.opt.breakindent = true
vim.opt.clipboard = 'unnamedplus'
-- Give more space for displaying messages (coc.nvim)
vim.opt.cmdheight = 2
vim.opt.colorcolumn = '81'
vim.opt.completeopt:remove('preview')
-- SPACES ALWAYS (queue flame war...)
vim.opt.expandtab = true
-- Source local (i.e. project-specific) vimrc files
vim.opt.exrc = true
-- UTF-8 Always FIXME: Check the macvim docs re: this
vim.opt.fileencoding = 'utf-8'
-- Folding on by default
vim.opt.foldenable = true
-- Fold everything by default
vim.opt.foldlevel = 1
-- Fold by markers
vim.opt.foldmethod = 'marker'
vim.opt.fillchars:append({
  stl = " ", stlnc = " ", vert = "|", fold = "=", diff = "-"
})
-- big history
vim.opt.history = 9999
-- incsearch
vim.opt.incsearch = true
-- always show status line
vim.opt.laststatus = 2
-- Dangerous, but useful
vim.opt.modeline = true
vim.opt.mouse = 'nih'
-- Don't autowrite
vim.opt.autowrite = false
-- Don't autowrite
vim.opt.autowriteall = false
-- Some language servers have issues with backup files
vim.opt.backup = false
-- Don't highlight cursor column, but do highlight line
vim.opt.cursorcolumn = false
vim.opt.hlsearch = false
-- Current mode is shown in statusline
vim.opt.showmode = false
-- So annoying
vim.opt.showmatch = false
-- Some language servers have issues with backup files
vim.opt.writebackup = false
-- Just stop with the bell already
vim.opt.visualbell = false
vim.opt.number = true
-- See jml#NumberToggle() in autoload/jml.vim
vim.opt.relativenumber = true
-- show cursor position
vim.opt.ruler = true
vim.opt.path:append({ "./include", "include" })

-- 20 rows in preview window
vim.opt.previewheight = 20
-- Don't allow Autocommands in the project-specific vimrc
vim.opt.secure = true
-- Rounds up shift to nearest multiple of 'sw'
vim.opt.shiftround = true
-- 2 spaces in every language
vim.opt.shiftwidth = 2
vim.opt.showbreak = ">>> "
vim.opt.showcmd = true
vim.opt.signcolumn = 'auto'
vim.opt.smartcase = true
-- use 'shiftwidth'
vim.opt.softtabstop = -1
vim.opt.spell = false
vim.opt.spelllang = 'en_us'
-- Split on RHS
vim.opt.splitright = true
-- Look in .git/ for tags files as well
vim.opt.tags = { "./tags", "tags", ".git/tags", ".git/bundler.tags", ".git/stdlib.tags" }
vim.opt.termguicolors = false
-- Pedantic, but worth it
vim.opt.textwidth = 80
-- mess with title
vim.opt.title = true
-- Seriously, that fucking bell
-- vim.opt.t_vb = ""
-- put undo files here
vim.opt.undodir = vim.fs.normalize("~/.vim/undo")
vim.opt.undofile = true
-- persistent undo
vim.opt.undolevels = 1000
-- Undo forced reload with :e!
vim.opt.undoreload = 10000
-- Having longer updatetime (default is 4000ms = 4s)
vim.opt.updatetime = 300

vim.opt.virtualedit = 'block'

-- WildMenu/WildIgnore
vim.opt.wildmenu = true
vim.opt.wildignore:append({
  "*.a", "*.o", "*.obj", "*.exe", "*.dll", "*.manifest",
  "*.DS_Store", "*.jpg", "*.bmp", "*.gif", "*.png", "*.jpeg",
  "*.pdf", "*.zip", "*.so", "*.dylib", "*.pyc", "*.pyo",
  "*.swp", "*.bak", "*.sw?", "*/tmp/*", "*/__pycache__/*"
})
vim.opt.wildmode = "list:full"

-- Formatting Options
vim.o.formatoptions = "qrn1j"

-- Shortmess
vim.o.shortmess = vim.o.shortmess .. "c"

-- RipGrep
if vim.fn.executable('rg') == 1 then
  vim.opt.grepprg = "rg --vimgrep --no-heading --color=never"
elseif vim.fn.executable('ag') == 1 then
  vim.opt.grepprg = "ag --nogroup --nocolor"
end

-- Global Variables
vim.g.node_host_prog = '/usr/bin/node'
vim.g.python3_host_prog = '/usr/bin/python3'

-- Highlight Groups
local hl = vim.api.nvim_create_augroup("JMLHighlights", {})
vim.api.nvim_clear_autocmds({ group = hl })
vim.api.nvim_create_autocmd("ColorScheme", {
  group = hl,
  pattern = "solarized",
  desc = "redefine default highlight groups",
  callback = function()
    -- vim.api.nvim_set_hl(0, '@lsp.type.property', {})
    vim.api.nvim_set_hl(0, '@lsp.type.variable', {})
    vim.api.nvim_set_hl(0, '@lsp.type.parameter', {})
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
  end,
})
