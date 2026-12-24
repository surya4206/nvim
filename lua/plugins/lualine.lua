return {
  'nvim-lualine/lualine.nvim',
  config = function()
    local mode = {
      'mode',
      fmt = function(str)
        return ' ' .. str
        -- return ' ' .. str:sub(1, 1) -- displays only the first character of the mode
      end,
    }

    local filename = {
      'filename',
      file_status = true, -- displays file status (readonly status, modified status)
      path = 0, -- 0 = just filename, 1 = relative path, 2 = absolute path
      symbols = {
        modified = '●',
        readonly = '󰈡',
        unnamed = '[No Name]',
        newfile = '[New]',
      },
    }

    local hide_in_width = function()
      return vim.fn.winwidth(0) > 80
    end

    local diagnostics = {
      'diagnostics',
      sources = { 'nvim_diagnostic' },
      sections = { 'error', 'warn' },
      symbols = { error = ' ', warn = ' ', info = ' ', hint = ' ' },
      colored = false,
      update_in_insert = false,
      always_visible = false,
      cond = hide_in_width,
    }

    local diff = {
      'diff',
      colored = false,
      symbols = { added = ' ', modified = ' ', removed = ' ' }, -- changes diff symbols
      cond = hide_in_width,
    }
    -- Custom function for LSP status (the gear icon in your image)
    local lsp = function()
      local msg = 'No LSP'
      local buf_ft = vim.api.nvim_buf_get_option(0, 'filetype')
      local clients = vim.lsp.get_clients()
      if next(clients) == nil then
        return msg
      end
      for _, client in ipairs(clients) do
        local filetypes = client.config.filetypes
        if filetypes and vim.fn.index(filetypes, buf_ft) ~= -1 then
          return ' ' .. client.name
        end
      end
      return msg
    end

    require('lualine').setup {
      options = {
        icons_enabled = true,
        -- theme = 'catppuccin', -- Set theme based on environment variable
        theme = 'auto',
        -- Some useful glyphs:
        -- https://www.nerdfonts.com/cheat-sheet
        --        
        section_separators = { left = '', right = '' },
        component_separators = { left = '', right = '' },
        disabled_filetypes = { 'alpha', 'neo-tree' },
        always_divide_middle = true,
      },
      sections = {
        lualine_a = { mode },
        lualine_b = {
          { 'filetype', icon_only = true, separator = '', padding = { left = 1, right = 0 } },
          filename,
        },
        lualine_c = { { 'branch', icon = '' } },
        lualine_x = {
          diff,
          diagnostics,
          { lsp, cond = hide_in_width },
        },
        lualine_y = {}, -- Left empty to keep the right side clean
        lualine_z = {
          -- Combined Location and Progress into one bubble as requested by your doodle
          { 'location', separator = '', padding = { left = 1, right = 0 } },
          { 'progress', padding = { left = 1, right = 1 } },
        },
      },
      inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = { { 'filename', path = 1 } },
        lualine_x = { { 'location', padding = 0 } },
        lualine_y = {},
        lualine_z = {},
      },
      tabline = {},
      extensions = { 'fugitive' },
    }
  end,
}
