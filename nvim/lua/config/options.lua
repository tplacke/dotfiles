-------------
-- Options --
-------------

-- Numbering & Cursor
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.wrap = false
vim.opt.scrolloff = 10
vim.opt.sidescrolloff = 8

-- Indentation
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.autoindent = true

-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.incsearch = true
vim.opt.inccommand = "split"

-- Visual
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"

-- File handling
vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.swapfile = false
vim.opt.undofile = true
vim.opt.undolevels = 10000
vim.opt.undodir = vim.fn.expand("~/.config/nvim/.undodir")

-- Folding behaviour
vim.opt.smoothscroll = true
vim.wo.foldmethod = "expr"
vim.opt.foldlevel = 99

-- Split behaviour
vim.opt.splitbelow = true
vim.opt.splitright = true

-- Fill char
vim.opt.listchars = { 
  tab = "» ",
  trail = "·",
  nbsp = "⎵"
}
vim.opt.fillchars = {
  fold = " ",
  foldsep = " ",
  diff = "/",
  eob = " ",
}

vim.opt.jumpoptions = "view"
vim.opt.linebreak = true
vim.opt.list = true
vim.opt.shiftround = true

-- Behaviour settings
vim.opt.hidden = true
vim.opt.errorbells = false
vim.opt.backspace = "indent,eol,start"
vim.opt.iskeyword:append("-")
vim.opt.clipboard = vim.env.SSH_TTY and "" or "unnamedplus"
vim.o.showtabline = 2
vim.opt.winborder = "rounded"
