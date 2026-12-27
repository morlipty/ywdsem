local api = vim.api
local autocmd = api.nvim_create_autocmd

local function augroup(name)
  return api.nvim_create_augroup(name, { clear = true })
end

autocmd({ 'TextYankPost', 'TextPutPost' }, {
  desc = 'Highlight text on yank and put',
  group = augroup('highlight_text_on_yank_and_put'),
  callback = function()
    vim.hl.hl_op({ timeout = 400 })
  end,
})

autocmd('FileType', {
  desc = 'Enable treesitter',
  group = augroup('treesitter'),
  callback = function(ev)
    if pcall(vim.treesitter.start, ev.buf) then
      vim.wo[0][0].foldmethod = 'expr'
      vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
    end
  end,
})

-- Restore cursor position after reopening file
autocmd('BufWinEnter', {
  desc = 'Restore cursor position after reopening file',
  group = augroup('restore_position'),
  callback = function(ev)
    local mark = api.nvim_buf_get_mark(ev.buf, '"')
    local line_count = api.nvim_buf_line_count(ev.buf)
    if mark[1] > 0 and mark[1] <= line_count then
      vim.cmd('normal! g`"zvzz')
    end
  end,
})

autocmd('FileType', {
  desc = 'Automatically enable spell checking for specified filetypes',
  group = augroup('spell'),
  pattern = { 'gitcommit', 'markdown' },
  callback = function()
    vim.wo.spell = true
  end,
})
