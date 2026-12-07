local vim = vim
local Plug = vim.fn['plug#']

vim.call('plug#begin')

-- Generic plugins
Plug('hrsh7th/cmp-nvim-lsp')
Plug('hrsh7th/cmp-buffer')
Plug('hrsh7th/cmp-path')
Plug('hrsh7th/cmp-cmdline')
Plug('hrsh7th/nvim-cmp')
Plug('hrsh7th/cmp-vsnip')
Plug('hrsh7th/vim-vsnip')
Plug('williamboman/mason.nvim')
Plug('williamboman/mason-lspconfig.nvim')
Plug('neovim/nvim-lspconfig')
Plug('nvim-lualine/lualine.nvim')
Plug('mhinz/vim-startify')
Plug('nvim-lua/plenary.nvim')
Plug('nvim-telescope/telescope.nvim')
Plug('akinsho/toggleterm.nvim')
Plug('lewis6991/gitsigns.nvim')
Plug('lukas-reineke/indent-blankline.nvim')
Plug('windwp/nvim-autopairs')
Plug('kyazdani42/nvim-web-devicons')
Plug('akinsho/bufferline.nvim')
Plug('liuchengxu/vim-which-key')
Plug('olimorris/codecompanion.nvim')
Plug('nvim-treesitter/nvim-treesitter', { ['do'] = ':TSUpdate' })
Plug('NMAC427/guess-indent.nvim')
Plug('numToStr/Comment.nvim')
Plug('vimwiki/vimwiki')
Plug('nvim-mini/mini.nvim')
Plug('rachartier/tiny-inline-diagnostic.nvim')
Plug('towolf/vim-helm')

-- Computer specific plugins 
Plug('catppuccin/nvim', { ['as'] = 'catppuccin' })

vim.call('plug#end')
