local colors = {
  -- base03  = '#002b36',
  -- base02  = '#073642',
  -- base01  = '#586e75',
  -- base00  = '#657b83',
  -- base0   = '#839496',
  -- base1   = '#93a1a1',
  -- base2   = '#eee8d5',
  -- base3   = '#fdf6e3',
  -- red     = '#dc322f',
  -- orange  = '#cb4b16',
  -- yellow  = '#b58900',
  -- green   = '#859900',
  -- blue    = '#268bd2',
  -- cyan    = '#2aa198',
  -- violet  = 13,
  -- magenta = '#d33682',
  base03  = 8,
  base02  = 0,
  base01  = 10,
  base00  = 11,
  base0   = 12,
  base1   = 14,
  base2   = 7,
  base3   = 15,
  blue    = 4,
  cyan    = 37,
  green   = 2,
  magenta = 5,
  orange  = 9,
  red     = 160,
  violet  = 13,
  yellow  = 3,
}

local theme = {
  normal = {
    a = { fg = colors.base2, bg = colors.blue, gui = 'bold' },
    b = { fg = colors.base3, bg = colors.base01 },
    c = { fg = colors.base01, bg = colors.base02 },
  },
  insert = {
    a = { fg = colors.base02, bg = colors.cyan, gui = 'bold' },
  },
  visual = {
    a = { fg = colors.base02, bg = colors.violet, gui = 'bold' },
  },
  replace = {
    a = { fg = colors.base2, bg = colors.red, gui = 'bold' },
  },
  inactive = {
    a = { fg = colors.base1, bg = colors.base03 },
    b = { fg = colors.base03, bg = colors.base00 },
    c = { fg = colors.base01, bg = 'NONE' },
  },
}

require('lualine').setup {
  options = {
    theme = theme,
    always_show_tabline = false,
  },
  sections = {
    lualine_c = {
      {
        'filename',
        color = function(section)
          return { fg = vim.bo.modified and colors.yellow or colors.base01 }
        end,
      },
    },
  },
  tabline = {
    lualine_a = { 'tabs' },
    lualine_b = {},
    lualine_c = { 'buffers' },
    lualine_x = {},
    lualine_y = {},
    lualine_z = {},
  },
  extensions = { 'fugitive', 'nerdtree' },
}
