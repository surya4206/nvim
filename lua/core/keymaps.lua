-- Set leader key
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Disable the spacebar key's default behavior in Normal and Visual modes
vim.keymap.set({ 'n', 'v' }, '<Space>', '<Nop>', { silent = true })

vim.keymap.set('t', 'ttm', '<C-\\><C-n>', { desc = 'Use jk to enter in terminal normal mode' })
vim.keymap.set('n', '<leader>vt', [[<cmd>vsplit | term<cr>A]], { desc = 'Open terminal in vertical split' })
vim.keymap.set('n', '<leader>ht', [[<cmd>split | term<cr>A]], { desc = 'Open terminal in horizontal split' })

-- For conciseness
local opts = { noremap = true, silent = true }

-- Helper function to merge options and description
local function map(mode, lhs, rhs, desc)
  local final_opts = vim.tbl_extend('force', opts, { desc = desc or '' })
  vim.keymap.set(mode, lhs, rhs, final_opts)
end

-- save file
map('n', '<C-s>', '<cmd> w <CR>')

-- save file without auto-formatting
map('n', '<leader>sn', '<cmd>noautocmd w <CR>')

-- quit file
map('n', '<C-q>', '<cmd> q <CR>')

-- delete single character without copying into register
map('n', 'x', '"_x')

-- Vertical scroll and center
map('n', '<C-d>', '<C-d>zz')
map('n', '<C-u>', '<C-u>zz')

-- Find and center
map('n', 'n', 'nzzzv')
map('n', 'N', 'Nzzzv')

-- Resize with arrows
map('n', '<Up>', ':resize -2<CR>')
map('n', '<Down>', ':resize +2<CR>')
map('n', '<Left>', ':vertical resize -2<CR>')
map('n', '<Right>', ':vertical resize +2<CR>')

-- Buffers
map('n', '<Tab>', ':bnext<CR>')
map('n', '<S-Tab>', ':bprevious<CR>')
map('n', '<leader>bx', ':bdelete!<CR>', 'Close Buffer') -- close buffer
map('n', '<leader>bn', '<cmd> enew <CR>', 'New Buffer') -- new buffer

-- Window management
map('n', '<leader>wv', '<C-w>v', 'Split Window Vertically') -- split window vertically
map('n', '<leader>wh', '<C-w>s', 'Split Window Horizontally') -- split window horizontally
map('n', '<leader>we', '<C-w>=', 'Split Window Equal Dimension') -- make split windows equal width & height
map('n', '<leader>wx', ':close<CR>', 'Close Current Window') -- close current split window

-- Navigate between splits
map('n', '<C-k>', ':wincmd k<CR>')
map('n', '<C-j>', ':wincmd j<CR>')
map('n', '<C-h>', ':wincmd h<CR>')
map('n', '<C-l>', ':wincmd l<CR>')

-- Tabs
map('n', '<leader>to', ':tabnew<CR>') -- open new tab
map('n', '<leader>tx', ':tabclose<CR>') -- close current tab
map('n', '<leader>tn', ':tabn<CR>') --  go to next tab
map('n', '<leader>tp', ':tabp<CR>') --  go to previous tab

-- Toggle line wrapping
map('n', '<leader>lw', '<cmd>set wrap!<CR>')

-- Stay in indent mod
map('v', '<', '<gv')
map('v', '>', '>gv')

-- Keep last yanked when pasting
map('v', 'p', '"_dP')

-- Diagnostic keymaps
vim.keymap.set('n', '[d', function()
  vim.diagnostic.jump { count = -1, float = true }
end, { desc = 'Go to previous diagnostic message' })

vim.keymap.set('n', ']d', function()
  vim.diagnostic.jump { count = 1, float = true }
end, { desc = 'Go to next diagnostic message' })

map('n', '<leader>dm', vim.diagnostic.open_float, 'Open floating diagnostic message')
map('n', '<leader>dl', vim.diagnostic.setloclist, 'Open diagnostics list')

-- DAP (Debug Adapter Protocol) keymaps
map('n', '<leader>db', '<cmd> DapToggleBreakpoint <CR>', 'Add breakpoint at line')
map('n', '<leader>dr', '<cmd> DapContinue <CR>', 'Start or continue the debugger')
