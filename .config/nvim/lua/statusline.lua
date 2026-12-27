local function update_lsp_client_names(ev)
  if not vim.api.nvim_buf_is_valid(ev.buf) then
    return
  end

  local clients = vim.lsp.get_clients({ bufnr = ev.buf })

  local detaching_id = ev.event == 'LspDetach' and ev.data.client_id
  local names = {}

  for _, client in ipairs(clients) do
    if client.id ~= detaching_id then
      names[#names + 1] = client.name
    end
  end

  table.sort(names)

  vim.b[ev.buf].lsp_client_names = #names > 0 and ' ' .. table.concat(names, ' ') or nil
end

vim.api.nvim_create_autocmd({ 'LspAttach', 'LspDetach' }, { callback = update_lsp_client_names })

local function mode(name, hl)
  return '%#Stl' .. hl .. '# ' .. name .. ' %* '
end

local modes = setmetatable({
  ['n'] = mode('NORMAL', 'Normal'),
  ['v'] = mode('VISUAL', 'Visual'),
  ['V'] = mode('V-LINE', 'Visual'),
  ['\22'] = mode('V-BLOCK', 'Visual'),
  ['s'] = mode('SELECT', 'Visual'),
  ['S'] = mode('S-LINE', 'Visual'),
  ['\19'] = mode('S-BLOCK', 'Visual'),
  ['i'] = mode('INSERT', 'Insert'),
  ['R'] = mode('REPLACE', 'Replace'),
  ['c'] = mode('COMMAND', 'Command'),
  ['r'] = mode('PROMPT', 'Command'),
  ['!'] = mode('SHELL', 'Command'),
  ['t'] = mode('TERMINAL', 'Terminal'),
}, {
  __index = function(t, m)
    local v = rawget(t, m:sub(1, 1)) or rawget(t, 'n')
    rawset(t, m, v)
    return v
  end,
})

local get_mode_info = vim.api.nvim_get_mode

function Statusline()
  return modes[get_mode_info().mode]
    .. (vim.b.minigit_summary_string or '')
    .. ' '
    .. (vim.b.minidiff_summary_string or '')
    .. '%=%<%F %r%m%h%='
    .. vim.diagnostic.status()
    .. (vim.b.lsp_client_names or '')
    .. ' %y'
end

vim.o.statusline = '%{%v:lua.Statusline()%}'
