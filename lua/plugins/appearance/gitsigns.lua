return {
	"lewis6991/gitsigns.nvim",
	config = function()
		require("gitsigns").setup({})
		vim.keymap.set("n", "<leader>gb", "<Cmd>Gitsigns blame<CR>")
		vim.keymap.set("n", "<leader>gl", "<Cmd>Gitsigns blame_line full=true<CR>")
		vim.keymap.set("n", "<leader>gt", "<Cmd>Gitsigns toggle_current_line_blame<CR>")
	end,
	enabled = true,
}
