local dap, dapui = require("dap"), require("dapui")

dapui.setup()

local function enable_debug_mappings()
	vim.keymap.set("n", "<F5>", dap.continue, {
		desc = "DAP: Continue",
	})

	vim.keymap.set("n", "<F10>", dap.step_over, {
		desc = "DAP: Step over",
	})

	vim.keymap.set("n", "<F11>", dap.step_into, {
		desc = "DAP: Step into",
	})

	vim.keymap.set("n", "<S-F11>", dap.step_out, {
		desc = "DAP: Step out",
	})

	-- F17 is shift + F5 in this terminal
	vim.keymap.set("n", "<F17>", function()
		require("dap").terminate()
		require("dapui").close()
	end, { desc = "DAP: Terminate and close UI" })
end

local function disable_debug_mappings()
	for _, key in ipairs({ "<F5>", "<F10>", "<F11>", "<S-F11>", "<F17>" }) do
		pcall(vim.keymap.del, "n", key)
	end
end

dap.listeners.before.attach.dapui_config = function()
	dapui.open()
end

dap.listeners.before.launch.dapui_config = function()
	dapui.open()
end

dap.listeners.after.event_initialized.dapui_config = function()
	enable_debug_mappings()
end

dap.listeners.before.event_terminated.dapui_config = function()
	dapui.close()
end

dap.listeners.before.event_exited.dapui_config = function()
	disable_debug_mappings()
	dapui.close()
end
