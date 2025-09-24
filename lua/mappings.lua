vim.keymap.set('n', '<Leader>\\', function()
  vim.call('jml#NumberToggle')
end)

-- F6 to toggle NerdTree
vim.keymap.set('n', '<F6>', '<cmd>NERDTreeToggle<cr>')

-- F7 to "show diagnostic on current line"
vim.keymap.set('n', '<F7>', function()
  vim.diagnostic.open_float({ scope = 'line', border = 'single' })
end)

-- F8 to toggle Tagbar
vim.keymap.set('n', '<F8>', '<cmd>TagbarToggle<cr>')

vim.keymap.set('v', '<CR>', '<Plug>(EasyAlign)', { remap = true })

vim.keymap.set({ 'n', 'i' }, '<F12>', '<cmd>syntax sync fromstart<cr>')

-- Make EasyAlign work with text objects (in visual)
-- e.g. vipga -> "visual select inner paragraph, go align"
--      gaip -> "go align inner paragraph"
vim.keymap.set({ 'n', 'x' }, 'ga', '<Plug>(EasyAlign)')
