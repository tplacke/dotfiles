-------------------
-- Initial setup --
-------------------

require("config")
require("lsp")


-------------
-- Plugins --
-------------

vim.pack.add({
  { src = "https://github.com/neanias/everforest-nvim" },             -- Colorscheme
  { src = "https://github.com/anAcc22/sakura.nvim.git" },
  { src = "https://github.com/Scysta/pink-panic.nvim.git" },
  { src = "https://github.com/rktjmp/lush.nvim.git" },
  { src = "https://github.com/nvim-tree/nvim-web-devicons" },         -- Icons
  { src = "https://github.com/nvim-treesitter/nvim-treesitter",       -- Treesitter
    version = "main" },
  { src = "https://github.com/GlennMm/pack-manager.nvim.git" },       -- Pack Manager
  { src = "https://github.com/stevearc/oil.nvim.git" },               -- Oil File Manager
  { src = "https://github.com/malewicz1337/oil-git.nvim.git" },       -- Oil Git
  { src = "https://github.com/JezerM/oil-lsp-diagnostics.nvim.git" }, -- Oil LSP diagnostics
  { src = "https://github.com/refractalize/oil-git-status.nvim" },    -- Oil Git Status
  { src = "https://github.com/nanozuki/tabby.nvim" },                 -- Tab Bar
  { src = "https://github.com/nvim-lualine/lualine.nvim" },           -- Lualine
  { src = "https://github.com/folke/which-key.nvim" },                -- Which-Key
  { src = "https://github.com/nvim-lua/plenary.nvim" },
  { src = "https://github.com/nvim-telescope/telescope-fzf-native.nvim.git" },
  { src = "https://github.com/nvim-telescope/telescope.nvim" },       -- Telescope Fuzzy Finder
  { src = "https://github.com/m4xshen/autoclose.nvim.git" },          -- Autoclose
  { src = "https://github.com/mason-org/mason.nvim" },                -- Mason
  { src = "https://github.com/mason-org/mason-lspconfig.nvim" },      -- Mason lsp
  { src = "https://github.com/neovim/nvim-lspconfig" },
  { src = "https://github.com/3rd/image.nvim.git" },                  -- Neovim image
  { src = "https://github.com/benlubas/molten-nvim" },
  { src = "https://github.com/linux-cultist/venv-selector.nvim" },
})


-- Plugin Setups --

-- Colorscheme
-- vim.cmd('colorscheme everforest')
-- require("lush").setup()
vim.cmd('colorscheme sakura')

-- Oil setup
require('plugins.oil')

-- Pack-Manager
require("pack-manager").setup()

-- Treesitter
require('plugins.treesitter')

-- Tabby
require('plugins.tabby')

-- Lualine
require('plugins.lualine')

-- Which-key
require('which-key').setup()

-- Autoclose
require('plugins.autoclose')

-- Mason
require('plugins.mason')

-- Image
require('plugins.image')

-- WhichPy
require('plugins.venv-selector')
require('plugins.telescope')







-------------------
-- Miscellaneous --
-------------------

-- ui2 interface
-- require('vim._core.ui2').enable({})

