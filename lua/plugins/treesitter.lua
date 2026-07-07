return {
	-- syntax highlighting, indentation, text objects
	{
		'nvim-treesitter/nvim-treesitter',
		branch = "master",
		build = ':TSUpdate',
		config = function()
			require('nvim-treesitter').setup({
				ensure_installed = {
					'cpp',
					'rust',
					'bash',
					'lua',
					'python',
					'toml',
					'yaml',
					'markdown',
					'markdown_inline',
					'latex',
					'nix',
					'vim',
					'vimdoc',
				},
				auto_install = true,
				highlight = { enable = true },
				indent = { enable = true },
			})
		end
	}
}
