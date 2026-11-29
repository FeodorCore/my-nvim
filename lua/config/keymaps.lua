vim.keymap.set("n", "<leader>vh", function()
	---@type boolean
	local current_state = not vim.lsp.inlay_hint.is_enabled()
	vim.lsp.inlay_hint.enable(current_state)
	vim.notify("Toggle LSP Inlay Hints: " .. (current_state and "included" or "off"), vim.log.levels.INFO)
end, { desc = "Toggle LSP Inlay Hints" })

vim.keymap.set("n", "<leader>vw", function()
	vim.opt.wrap = not vim.opt.wrap:get()
	vim.notify("Toggle Line Wrap: " .. (vim.opt.wrap and "included" or "off"), vim.log.levels.INFO)
end, { desc = "Toggle Line Wrap" })

vim.keymap.set("n", "<leader>vf", function()
	if vim.opt.foldcolumn:get() == "0" then
		vim.opt.foldcolumn = "1"
	else
		vim.opt.foldcolumn = "0"
	end
	vim.notify(
		"Toggle Fold Column: " .. ((vim.opt.foldcolumn:get() == "1") and "included" or "off"),
		vim.log.levels.INFO
	)
end, { desc = "Toggle Fold Column" })

vim.keymap.set("n", "<leader>s", function()
	---@type boolean
	local size = vim.opt_local.shiftwidth:get() == 4 and 2 or 4
	vim.opt_local.tabstop = size
	vim.opt_local.shiftwidth = size
	vim.opt_local.softtabstop = size
	vim.notify("Indent size: " .. size, vim.log.levels.INFO)
end, { desc = "Toggle indent size (2 / 4)" })

-- moving
vim.keymap.set("n", "<C-h>", "<C-w>h", { silent = true, desc = "Go to left window" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { silent = true, desc = "Go to right window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { silent = true, desc = "Go to down window" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { silent = true, desc = "Go to up window" })

vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })
