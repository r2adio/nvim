require("set")
require("autocmds")
require("lsp")
require("pack")
require("remap")

vim.cmd.colorscheme("quiet")
vim.api.nvim_set_hl(0, "Normal", { fg = "#bbbcc7", bg = "#111214" })
vim.api.nvim_set_hl(0, "NormalFloat", { fg = "#bbbcc7", bg = "#111214" })

require("vim._core.ui2").enable({
	enable = true,
	msg = {
		---@type string|table<string, 'cmd'|'msg'|'pager'> Default message target
		---or table mapping |ui-messages| kinds, triggers and IDs to a target.
		---Table keys are Lua patterns matching the start of the message ID. 'default'
		---mapping applies to any omitted kind: { default = 'cmd', progress = 'msg' }.
		targets = "cmd",
		dialog = { height = 0.5 },
		msg = { height = 0.5 },
		pager = { height = 0.999 },
	},
})

vim.cmd("packadd cfilter")
vim.cmd("packadd nvim.difftool")
vim.cmd("packadd nvim.undotree")
