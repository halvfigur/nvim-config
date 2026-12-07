local dap = require("dap")

-- dap.defaults.fallback.auto_continue_if_many_stopped = false

-- Highlight group for the current execution line
vim.api.nvim_set_hl(0, "DapStoppedLine", {
	link = "Visual",
	default = true,
})

-- Configure the stopped sign
vim.fn.sign_define("DapStopped", {
	text = "▶",
	texthl = "DiagnosticSignWarn",
	linehl = "DapStoppedLine",
})
