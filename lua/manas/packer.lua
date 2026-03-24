return require('packer').startup(function(use)
	use 'wbthomason/packer.nvim'

	-- Telescope + extensions
	use {
		'nvim-telescope/telescope.nvim', tag = '0.1.8',
		requires = { {'nvim-lua/plenary.nvim'} }
	}
	use { 'nvim-telescope/telescope-fzf-native.nvim', run = 'make' }

	-- Formatter / Linter
	use {
		"nvimtools/none-ls.nvim",
		requires = { "nvim-lua/plenary.nvim" },
	}

	-- Colorscheme
	use({
		'rose-pine/neovim',
		as = 'rose-pine',
		config = function()
			vim.cmd("colorscheme rose-pine")
		end
	})

	-- Treesitter
	use('nvim-treesitter/nvim-treesitter', {run = ':TSUpdate'})
	use 'nvim-treesitter/nvim-treesitter-context'

	-- Harpoon
	use('ThePrimeagen/harpoon')

	-- LSP + Autocompletion
	use {
		'VonHeikemen/lsp-zero.nvim',
		branch = 'v3.x',
		requires = {
			{'neovim/nvim-lspconfig'},
			{'williamboman/mason.nvim'},
			{'williamboman/mason-lspconfig.nvim'},
			{'hrsh7th/nvim-cmp'},
			{'hrsh7th/cmp-buffer'},
			{'hrsh7th/cmp-path'},
			{'saadparwaiz1/cmp_luasnip'},
			{'hrsh7th/cmp-nvim-lsp'},
			{'hrsh7th/cmp-nvim-lua'},
			{'L3MON4D3/LuaSnip'},
			{'rafamadriz/friendly-snippets'},
		}
	}

	-- GitHub Copilot
	use 'github/copilot.vim'
	use {
		'zbirenbaum/copilot.lua',
		requires = { 'zbirenbaum/copilot-cmp' },
	}
	use 'zbirenbaum/copilot-cmp'

	-- Copilot Chat
	use {
		'CopilotC-Nvim/CopilotChat.nvim',
		requires = {
			'zbirenbaum/copilot.lua',
			'nvim-lua/plenary.nvim',
		},
	}

	-- File tree
	use {
		'nvim-tree/nvim-tree.lua',
		requires = { 'nvim-tree/nvim-web-devicons' },
	}

	-- Git
	use 'lewis6991/gitsigns.nvim'
	use 'tpope/vim-fugitive'

	-- Better UI
	use 'stevearc/dressing.nvim'

	-- LSP progress indicator
	use 'j-hui/fidget.nvim'

	-- TODO/FIXME/NOTE highlights
	use {
		'folke/todo-comments.nvim',
		requires = 'nvim-lua/plenary.nvim',
	}

	-- Diagnostics list panel
	use {
		'folke/trouble.nvim',
		requires = 'nvim-tree/nvim-web-devicons',
	}

	-- HTML tag auto-rename
	use 'AndrewRadev/tagalong.vim'

	-- Comment toggling
	use 'numToStr/Comment.nvim'

	use 'tpope/vim-surround'
	use 'windwp/nvim-autopairs'
	use 'norcalli/nvim-colorizer.lua'
	use 'nvim-lualine/lualine.nvim'
	use 'lukas-reineke/indent-blankline.nvim'

end)
