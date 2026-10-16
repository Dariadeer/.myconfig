local dap = require("dap")
local dapui = require("dapui")
require("mason-nvim-dap").setup({
	automatic_installation = true,
	handlers = {},
	ensure_installed = { "delve", "netcoredbg" },
})
dapui.setup({
	icons = { expanded = "▾", collapsed = "▸", current_frame = "*" },
	controls = {
		icons = {
			pause = "⏸",
			play = "▶",
			step_into = "⏎",
			step_over = "⏭",
			step_out = "⏮",
			step_back = "b",
			run_last = "▶▶",
			terminate = "⏹",
			disconnect = "⏏",
		},
	},
	layouts = {
		{
			elements = {
				{ id = "scopes", size = 0.30 },
				{ id = "breakpoints", size = 0.20 },
				{ id = "stacks", size = 0.30 },
				{ id = "watches", size = 0.20 },
			},
			size = 40,
			position = "left",
		},
		{ elements = { { id = "repl", size = 0.6 }, { id = "console", size = 0.4 } }, size = 10, position = "bottom" },
	},
})
require("dap-go").setup({ delve = { detached = vim.fn.has("win32") == 0 } })
require("nvim-dap-virtual-text").setup({})
dap.listeners.after.event_initialized.dapui_config = dapui.open
dap.listeners.before.event_terminated.dapui_config = dapui.close
dap.listeners.before.event_exited.dapui_config = dapui.close
dap.adapters.coreclr =
	{ type = "executable", command = "/usr/local/bin/netcoredbg/netcoredbg", args = { "--interpreter=vscode" } }
dap.configurations.cs = {
	{
		type = "coreclr",
		name = "launch - netcoredbg",
		request = "launch",
		program = function()
			return vim.fn.input("Path to dll", vim.fn.getcwd() .. "/bin/Debug/", "file")
		end,
	},
}
require("config.dap.python")
require("config.dap.cpp")
vim.keymap.set("n", "<F5>", dap.continue, { desc = "Debug: Start/Continue" })
vim.keymap.set("n", "<F1>", dap.step_into, { desc = "Debug: Step Into" })
vim.keymap.set("n", "<F2>", dap.step_over, { desc = "Debug: Step Over" })
vim.keymap.set("n", "<F3>", dap.step_out, { desc = "Debug: Step Out" })
vim.keymap.set("n", "<leader>b", dap.toggle_breakpoint, { desc = "Debug: Toggle Breakpoint" })
vim.keymap.set("n", "<leader>B", function()
	dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
end, { desc = "Debug: Set Breakpoint" })
vim.keymap.set("n", "<F7>", dapui.toggle, { desc = "Debug: Toggle UI" })
