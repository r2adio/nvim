vim.pack.add({ "gh:mfussenegger/nvim-dap", "gh:igorlfs/nvim-dap-view" })
local dap = require("dap")

dap.adapters.lldb = {
	type = "executable",
	command = "/Library/Developer/CommandLineTools/usr/bin/lldb-dap",
	name = "lldb",
}

dap.configurations.c = {
	{
		name = "Launch",
		type = "lldb",
		request = "launch",
		program = function()
			return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
		end,
		cwd = "${workspaceFolder}",
		stopOnEntry = false,
		args = {},
	},
}
dap.configurations.cpp = dap.configurations.c
dap.configurations.rust = dap.configurations.c
