local utils = require("utils")

vim.keymap.set("n", "<leader>rn", "<Cmd>lua vim.lsp.buf.rename()<CR>", { remap = false, silent = true })
vim.keymap.set("n", "<leader>q", "<Cmd>lua vim.lsp.buf.code_action()<CR>", { remap = false, silent = true })
vim.keymap.set("n", "<leader>;", "<Cmd>lua vim.diagnostic.goto_next()<CR>", { remap = false, silent = true })
vim.keymap.set("n", "<leader>'", "<Cmd>lua vim.diagnostic.goto_prev()<CR>", { remap = false, silent = true })
vim.keymap.set("n", "gd", "<Cmd>Telescope lsp_definitions<CR>", { remap = false, silent = true })
vim.keymap.set("n", "gi", "<Cmd>lua vim.lsp.buf.implementation()<CR>", { remap = false, silent = true })
vim.keymap.set("n", "K", "<Cmd>lua vim.lsp.buf.hover()<CR>", { remap = false, silent = true })
vim.keymap.set("n", "X", "<Cmd>bd<CR>", { remap = false, silent = true })

-- Debugging
utils.map("n", "<F5>", "<Cmd><CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>bp", "<Cmd>DapToggleBreakpoint<CR>", { remap = false, silent = true })

-- Start debugger in current test method
vim.keymap.set("n", "<leader>td", function()
	local filetype = vim.bo.filetype

	if filetype == "java" then
		vim.cmd("JavaTestDebugCurrentMethod")
	elseif filetype == "go" then
		vim.cmd("GoDebugTest")
	else
		vim.notify("Test debugging is not configured for filetype: " .. filetype, vim.log.levels.WARN)
	end
end, { desc = "Debug current test method" })
