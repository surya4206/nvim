-- Custom code snippets for different purposes

-- Prevent LSP from overwriting treesitter color settings
-- https://github.com/NvChad/NvChad/issues/1907
vim.hl.priorities.semantic_tokens = 95 -- Or any number lower than 100, treesitter's priority level

-- 2. Set Diagnostic Highlights (Proper way to get transparent bg)
-- This ensures the background stays clear even if the theme tries to change it
vim.api.nvim_set_hl(0, 'DiagnosticVirtualTextError', { bg = 'NONE', fg = '#db4b4b' })
vim.api.nvim_set_hl(0, 'DiagnosticVirtualTextWarn', { bg = 'NONE', fg = '#e0af68' })
vim.api.nvim_set_hl(0, 'DiagnosticVirtualTextInfo', { bg = 'NONE', fg = '#0db9d7' })
vim.api.nvim_set_hl(0, 'DiagnosticVirtualTextHint', { bg = 'NONE', fg = '#10b981' })

-- Appearance of diagnostics
vim.diagnostic.config {
  virtual_text = {
    prefix = '●',
    -- Add a custom format function to show error codes
    format = function(diagnostic)
      local code = diagnostic.code and string.format('[%s]', diagnostic.code) or ''
      return string.format('%s %s', code, diagnostic.message)
    end,
  },
  underline = false,
  update_in_insert = true,
  float = {
    source = true, -- Or "if_many"
  },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = ' ',
      [vim.diagnostic.severity.WARN] = ' ',
      [vim.diagnostic.severity.INFO] = ' ',
      [vim.diagnostic.severity.HINT] = '󰌵 ',
    },
  },
  -- Make diagnostic background transparent
  on_ready = function()
    vim.cmd 'highlight DiagnosticVirtualText guibg=NONE'
  end,
}

-- Highlight on yank
local highlight_group = vim.api.nvim_create_augroup('YankHighlight', { clear = true })
vim.api.nvim_create_autocmd('TextYankPost', {
  callback = function()
    vim.hl.on_yank()
  end,
  group = highlight_group,
  pattern = '*',
})
