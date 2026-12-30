return {
	"HiPhish/rainbow-delimiters.nvim",
	config = function()
		local function set_rainbow_colors()
			vim.api.nvim_set_hl(0, "RainbowDelimiterRed", { fg = "#ff3b5c" }) -- Red
			vim.api.nvim_set_hl(0, "RainbowDelimiterOrange", { fg = "#ff9944" }) -- Peach
			vim.api.nvim_set_hl(0, "RainbowDelimiterYellow", { fg = "#ffee33" }) -- Yellow
			vim.api.nvim_set_hl(0, "RainbowDelimiterGreen", { fg = "#33ff66" }) -- Green
			vim.api.nvim_set_hl(0, "RainbowDelimiterCyan", { fg = "#2bffd6" }) -- Teal
			vim.api.nvim_set_hl(0, "RainbowDelimiterBlue", { fg = "#4d94ff" }) -- Blue
			vim.api.nvim_set_hl(0, "RainbowDelimiterViolet", { fg = "#c07bff" }) -- Mauve
		end
		set_rainbow_colors()
	end,
}
