return { -- Highlight, edit, and navigate code
  'nvim-treesitter/nvim-treesitter',
  build = ':TSUpdate',
  -- [[ Configure Treesitter ]] See `:help nvim-treesitter`
  opts = {
    ensure_installed = {
      'lua',
      'python',
      'cpp',
      'javascript',
      'typescript',
      'vimdoc',
      'vim',
      'terraform',
      'sql',
      'dockerfile',
      'toml',
      'json',
      'java',
      'groovy',
      'go',
      'graphql',
      'yaml',
      'make',
      'cmake',
      'markdown',
      'bash',
      'tsx',
      'css',
      'html',
    },
    highlight = {
      enable = true,
    },
    indent = { enable = true, disable = { 'ruby' } },
  },

  config = function(_, opts)
    local ts = require 'nvim-treesitter'

    -- 1. Install Parsers
    -- Remove problematic parsers: 'regex', 'gitignore', 'markdown_inline'
    ts.install(opts.ensure_installed, { sync = true })

    -- 2. Set up autocmds to enable features per file type.
    vim.api.nvim_create_autocmd('FileType', {
      callback = function(event)
        local buf = event.buf
        local ft = event.match

        -- Enable Treesitter highlighting
        if opts.highlight.enable then
          -- SIMPLIFIED: Just start treesitter without checking parser state
          pcall(vim.treesitter.start, buf, ft)
        end

        -- Configure Treesitter-based indentation
        --if opts.indent.enable then
        --local indent_disabled = vim.tbl_contains(opts.indent.disable or {}, ft)
        --if not indent_disabled then
        --vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        --end
        --end
      end,
    })
  end,
}
