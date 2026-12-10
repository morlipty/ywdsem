vim.pack.add({
  { src = 'https://github.com/neovim/nvim-lspconfig' },
})

vim.lsp.enable({
  -- lua
  'lua_ls',
  -- bash
  'bashls',
  -- c
  'clangd',
  -- python
  'ty',
  'ruff',
  -- rust
  'rust_analyzer',
  -- markdown
  'marksman',
  -- github actions
  'gh_actions_ls',
  -- fish
  'fish_lsp',
})
