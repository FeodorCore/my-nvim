return {
	"nvim-neo-tree/neo-tree.nvim",
	branch = "v3.x",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"MunifTanjim/nui.nvim",
		"nvim-tree/nvim-web-devicons",
	},
	lazy = false,
	config = function()
		require("neo-tree").setup({
			window = {
				position = "float",
			},
			popup_border_style = "",
		})

		vim.keymap.set("n", "<leader>e", "<Cmd>Neotree toggle<CR>", { desc = "Neotree toggle" })
	end,
}
