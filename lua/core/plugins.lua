local ensure_packer = function()
  local fn = vim.fn
  local install_path = fn.stdpath('data')..'/site/pack/packer/start/packer.nvim'
  if fn.empty(fn.glob(install_path)) > 0 then
    fn.system({'git', 'clone', '--depth', '1', 'https://github.com/wbthomason/packer.nvim', install_path})
    vim.cmd [[packadd packer.nvim]]
    return true
  end
  return false
end

local packer_bootstrap = ensure_packer()

return require('packer').startup(function(use)
  use 'wbthomason/packer.nvim'
  use 'ellisonleao/gruvbox.nvim'
  use 'nvim-tree/nvim-tree.lua'
  use 'nvim-tree/nvim-web-devicons'
  use 'nvim-lualine/lualine.nvim'
  use 'nvim-treesitter/nvim-treesitter'
  use {
    'nvim-telescope/telescope.nvim',
    tag = '0.1.0',
    requires = { {'nvim-lua/plenary.nvim'} }
  }
  -- Autocompletion Engine
  use 'hrsh7th/nvim-cmp'             -- The completion plugin
  use 'hrsh7th/cmp-buffer'          -- Buffer completions
  use 'hrsh7th/cmp-path'            -- File path completions
  use 'hrsh7th/cmp-nvim-lsp'        -- LSP completions
  use 'L3MON4D3/LuaSnip'            -- Snippet engine
  use 'saadparwaiz1/cmp_luasnip'     -- Snippet completions

  -- LSP Support
  use 'neovim/nvim-lspconfig'       -- Easy LSP configuration
  use 'williamboman/mason.nvim'     -- Package manager for LSP servers
  use 'williamboman/mason-lspconfig.nvim'  
  use 'NvChad/nvim-colorizer.lua'
    
  -- image viewing
  use({
    "3rd/image.nvim",
    config = function()
      require("image").setup({
        backend = "kitty", -- or "ueberzug" depending on your terminal
        integrations = {
          nvimtree = {
            enabled = true,
          },
        },
      })
    end
  })

  -- tabs
  use({
    'akinsho/bufferline.nvim',
    tag = "*",
    requires = 'nvim-tree/nvim-web-devicons',
    config = function()
      require("bufferline").setup({})
    end
  })

  -- indentation
  use({
    'windwp/nvim-autopairs',
    config = function()
      require("nvim-autopairs").setup({
        check_ts = true, -- Enable Treesitter integration
      })
    end
  })

  -- prettier
  use 'nvim-lua/plenary.nvim' -- Already required by telescope
  use 'nvimtools/none-ls.nvim'
  use 'jay-babu/mason-null-ls.nvim'
  -- My plugins here
  -- use 'foo1/bar1.nvim'
  -- use 'foo2/bar2.nvim'

  -- Automatically set up your configuration after cloning packer.nvim
  -- Put this at the end after all plugins
  if packer_bootstrap then
    require('packer').sync()
  end
end)
