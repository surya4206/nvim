return {
  'catppuccin/nvim',
  name = 'catppuccin',
  lazy = false,
  priority = 1000,
  config = function()
    require('catppuccin').setup {
      flavour = 'macchiato', -- or latte, macchiato, mocha
      --transparent_background = true,
      -- Customize as needed
    }
    vim.cmd.colorscheme 'catppuccin'
    vim.api.nvim_set_hl(0, 'LineNrAbove', { fg = 'white' })
    vim.api.nvim_set_hl(0, 'LineNrBelow', { fg = 'white' })
  end,
}
