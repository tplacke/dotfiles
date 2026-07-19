------------
-- Kemaps --
------------

local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Leader key
vim.g.mapleader = ' '


-- Buffer navigation (Tabby) --

-- Tab/Shift-Tab
map('n', '<tab>', ':tabn<CR>', { desc = "Next buffer" })
map('n', '<S-tab>', ':tabp<CR>', { desc = "Previous buffer" })

-- Move tabs
map('n', '<leader>tmp', ':-tabmove<CR>', { desc = "Move tab to previous position" })
map('n', '<leader>tmn', ':+tabmove<CR>', { desc = "Move tab to next position" })

-- Oil --
map('n', '-', '<CMD>Oil<CR>', { desc = "Open parent directory" })
map('n', '<C-t>', ':$tabnew<CR>:Oil<CR>', { desc = "Create new tab" })
map("n", "<C-x>", ":tabclose<cr>", { desc = "Close Tab" })


-- Window management --

-- Move between windows
map('n', '<C-h>', '<C-w>h', { desc = 'Go to Left Window', remap = true })
map('n', '<C-j>', '<C-w>j', { desc = 'Go to Lower Window', remap = true })
map('n', '<C-k>', '<C-w>k', { desc = 'Go to Upper Window', remap = true })
map('n', '<C-l>', '<C-w>l', { desc = 'Go to Right Window', remap = true })

-- Resize windows
map('n', '<C-S-k>', '<cmd>resize +5<CR>', opts)
map('n', '<C-S-j>', '<cmd>resize -5<CR>', opts)
map('n', '<C-S-h>', '<cmd>vertical resize -5<CR>', opts)
map('n', '<C-S-l>', '<cmd>vertical resize +5<CR>', opts)

-- Window splitting
map('n', '<leader>ww', '<C-w>p', { desc = 'Other window', remap = true })
map('n', '<leader>wd', '<C-w>c', { desc = 'Delete window', remap = true })
map('n', '<leader>sh', '<C-w>s', { desc = 'Split window below', remap = true })
map('n', '<leader>sv', '<C-w>v', { desc = 'Other window right', remap = true })


-- Smart Line Movement --

-- Move lines up/down
map("n", "<A-j>", "<cmd>execute 'move .+' . v:count1<cr>==", { desc = "Move Down" })
map("n", "<A-k>", "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = "Move Up" })
map("i", "<A-j>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move Down" })
map("i", "<A-k>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move Up" })
map("v", "<A-j>", ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", { desc = "Move Down" })
map("v", "<A-k>", ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", { desc = "Move Up" })

-- Line start/end
map("n", "gl", "$", { desc = "Go to end of line" })
map("n", "gh", "^", { desc = "Go to start of line" })

-- Select all
map("n", "==", "gg<S-v>G")

-- Clear search highlighting
map({ "i", "n" }, "<esc>", "<cmd>noh<cr><esc>", { desc = "Escape and Clear hlsearch" })

-- Smart search navigation
map("x", "n", "'Nn'[v:searchforward]", { expr = true, desc = "Next Search Result" })
map("x", "N", "'nN'[v:searchforward]", { expr = true, desc = "Prev Search Result" })


-- Smart Text Editing --

-- Better indenting
map('v', '<', '<gv')
map('v', '>', '>gv')

-- Copy whole file to clipboard
map('n', '<C-y>', ':%y+<CR>', opts)


-- Terminal Integration --

-- Terminal mode navigation
map("t", "<esc><esc>", "<c-\\><c-n>", { desc = "Enter Normal Mode" })
map("t", "<C-h>", "<cmd>wincmd h<cr>", { desc = "Go to Left Window" })
map("t", "<C-j>", "<cmd>wincmd j<cr>", { desc = "Go to Lower Window" })
map("t", "<C-k>", "<cmd>wincmd k<cr>", { desc = "Go to Upper Window" })
map("t", "<C-l>", "<cmd>wincmd l<cr>", { desc = "Go to Right Window" })
map("t", "<C-/>", "<cmd>close<cr>", { desc = "Hide Terminal" })
map("t", "<c-_>", "<cmd>close<cr>", { desc = "which_key_ignore" })


-- Folding Navigation --

-- Close all folds except current one
map("n", "zv", "zMzvzz", { desc = "Close all folds except the current one" })
map("n", "vz", "za", { desc = "Toggle folds" })

-- Smart fold navigation
map("n", "zj", "zcjzOzz", { desc = "Close current fold when open. Always open next fold." })
map("n", "zk", "zckzOzz", { desc = "Close current fold when open. Always open previous fold." })


-- Utility Shortcuts --

-- Toggle line wrapping
map("n", "<leader>tw", "<cmd>set wrap!<CR>", { desc = "Toggle Wrap", silent = true })

-- Fix spelling (picks first suggestion)
map("n", "z0", "1z=", { desc = "Fix word under cursor" })


-- Scroll lock --

map('n', '<leader>to', function()
  vim.opt.scrolloff = 999 - vim.o.scrolloff
end)



