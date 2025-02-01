require("nvim-treesitter.configs").setup({
	ensure_installed = {
		"c",
		"cmake",
		"typescript",
		"tsx",
		"graphql",
		"bash",
		"lua",
		"python",
		"go",
	},
	highlight = {
		enable = true,
		additional_vim_regex_highlighting = false,
	},
	indent = {
		enable = true,
	},
})
