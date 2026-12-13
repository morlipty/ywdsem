local autocmd = vim.api.nvim_create_autocmd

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

autocmd({ 'LspAttach', 'LspDetach' }, { callback = update_lsp_client_names })

local function mode(name, hl)
  return '%#Stl' .. hl .. 'Inv#▐%#Stl' .. hl .. '#' .. name .. '%#Stl' .. hl .. 'Inv#▌%* '
end

-- stylua: ignore start
local modes = {
  ['n']   = mode('NORMAL', 'Normal'),
  ['v']   = mode('VISUAL', 'Visual'),
  ['V']   = mode('V-LINE', 'Visual'),
  ['\22'] = mode('V-BLCK', 'Visual'),
  ['s']   = mode('SELECT', 'Visual'),
  ['S']   = mode('S-LINE', 'Visual'),
  ['\19'] = mode('S-BLCK', 'Visual'),
  ['i']   = mode('INSERT', 'Insert'),
  ['R']   = mode('REPLCE', 'Replace'),
  ['c']   = mode('CMDLIN', 'Command'),
  ['r']   = mode('PROMPT', 'Command'),
  ['!']   = mode('  SH  ', 'Command'),
  ['t']   = mode(' TERM ', 'Terminal'),
}
-- stylua: ignore end

local function get_mode()
  local m = vim.api.nvim_get_mode().mode
  return modes[m:sub(1, 1)] or modes.n
end

function Statusline()
  return get_mode()
    .. (vim.b.minigit_summary_string or '')
    .. ' '
    .. (vim.b.minidiff_summary_string or '')
    .. '%=%<%F %r%m%h%='
    .. vim.diagnostic.status()
    .. (vim.b.lsp_client_names or '')
    .. ' %y'
end

vim.o.statusline = '%{%v:lua.Statusline()%}'
