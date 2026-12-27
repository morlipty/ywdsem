vim.pack.add({ { src = 'https://github.com/catppuccin/nvim', name = 'catppuccin' } })

local catppuccin = require('catppuccin')

catppuccin.setup({
  flavour = 'mocha',
  dim_inactive = {
    enabled = true,
  },
  float = {
    transparent = true,
    solid = false,
  },
  styles = {
    functions = { 'italic' },
  },
  custom_highlights = function(c)
    return {
      BlinkCmpMenuBorder = { bg = c.none },
      StlNormal = { bg = c.blue, fg = c.mantle, bold = true },
      StlInsert = { fg = c.base, bg = c.green, bold = true },
      StlTerminal = { fg = c.base, bg = c.green, bold = true },
      StlCommand = { fg = c.base, bg = c.peach, bold = true },
      StlVisual = { fg = c.base, bg = c.mauve, bold = true },
      StlReplace = { fg = c.base, bg = c.red, bold = true },
    }
  end,
  integrations = {
    mini = {
      indentscope_color = 'mauve',
    },
    markview = false,
  },
})

vim.cmd.colorscheme('catppuccin-nvim')
