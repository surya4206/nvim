return {
  'catppuccin/nvim',
  name = 'catppuccin',
  lazy = false,
  priority = 1000,
  config = function()
    local catppuccin = require 'catppuccin'

    -- Initial state for transparency
    local bg_transparent = true

    catppuccin.setup {
      flavour = 'mocha', -- latte, frappe, macchiato, mocha
      transparent_background = bg_transparent,
      show_end_of_buffer = false, -- similar to nord_borders = false
      term_colors = true,
      styles = {
        comments = {}, -- No italics
        conditionals = {},
        loops = {},
        functions = {},
        keywords = {},
        strings = {},
        variables = {},
        numbers = {},
        booleans = {},
        properties = {},
        types = {},
        operators = {},
      },
      integrations = {
        cmp = true,
        gitsigns = true,
        nvimtree = true,
        treesitter = true,
        notify = false,
        mini = {
          enabled = true,
          indentscope_color = '',
        },
      },
    }

    -- Load the colorscheme
    vim.cmd.colorscheme 'catppuccin-mocha'

    -- Toggle background transparency function
    local toggle_transparency = function()
      bg_transparent = not bg_transparent
      catppuccin.setup { transparent_background = bg_transparent }
      vim.cmd.colorscheme 'catppuccin-mocha'
    end

    vim.keymap.set('n', '<leader>bg', toggle_transparency, {
      noremap = true,
      silent = true,
      desc = 'Toggle Background Transparency',
    })
  end,
}
