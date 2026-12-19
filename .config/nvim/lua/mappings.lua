local map = vim.keymap.set

-- Copy and paste
map({ 'n', 'x' }, '<leader>y', '"+y', { desc = 'Copy to system clipboard' })
map('n', '<leader>p', '"+p', { desc = 'Paste from system clipboard' })
map('x', '<leader>p', '"+P', { desc = 'Paste from system clipboard' })

-- Center screen on jumps
map('n', '<C-d>', '<C-d>zz')
map('n', '<C-u>', '<C-u>zz')
map('n', 'n', 'nzzzv')
map('n', 'N', 'Nzzzv')

-- Better movement in insert mode
map('i', '<M-h>', '<Left>')
map('i', '<M-j>', '<Down>')
map('i', '<M-k>', '<Up>')
map('i', '<M-l>', '<Right>')

-- Window resizing
map('n', '<C-Up>', '<C-w>+')
map('n', '<C-Down>', '<C-w>-')
map('n', '<C-Right>', '<C-w>>')
map('n', '<C-Left>', '<C-w><')

-- Clear highlighting
map('n', '<Esc>', vim.cmd.nohlsearch)

-- Reselect latest changed, put, or yanked text
map('n', 'gV', function()
  return '`[' .. vim.fn.getregtype():sub(1, 1) .. '`]'
end, {
  expr = true,
  replace_keycodes = false,
  desc = 'Visually select changed text',
})

-- Search inside visually highlighted text
map('x', 'g/', '<esc>`</\\%V', { silent = false, desc = 'Search inside visual selection' })

-- Toggles
map('n', '<leader>tw', '<Cmd>setlocal wrap!<CR>', { desc = 'Toggle Wrapping' })
map('n', '<leader>ts', '<Cmd>setlocal spell!<CR>', { desc = 'Toggle Spell' })
map('n', '<leader>tr', '<Cmd>setlocal relativenumber!<CR>', { desc = 'Toggle Relative numbers' })

map('n', '<leader>ti', function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = 'Toggle LSP inlay hints' })

map('n', '<leader>tc', function()
  vim.lsp.codelens.enable(not vim.lsp.codelens.is_enabled())
end, { desc = 'Toggle Codelens' })
