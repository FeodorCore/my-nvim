return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		require("nvim-treesitter").install({
			"python",
			"toml",
			"java",
			"xml",
			"c",
			"cpp",
			"html",
			"css",
			"javascript",
			"typescript",
			"tsx",
			"json",
			"php",
			"markdown",
		})
		vim.api.nvim_create_autocmd("FileType", {
			pattern = {
				"python",
				"toml",
				"java",
				"xml",
				"c",
				"cpp",
				"html",
				"css",
				"javascript",
				"javascriptreact",
				"typescript",
				"typescriptreact",
				"json",
				"php",
				"markdown",
			},
			callback = function()
				vim.treesitter.start()
			end,
		})
	end,
}
