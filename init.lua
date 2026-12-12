require("set")
require("autocmds")
require("snippets")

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
vim.pack.add({ "gh:danymat/neogen" })
vim.pack.add({ "gh:lervag/wiki.vim" })
vim.pack.add({ "gh:justinmk/guh.nvim" })
vim.pack.add({ "gh:tpope/vim-fugitive" })
vim.pack.add({ "gh:stevearc/conform.nvim" })
vim.pack.add({ "gh:mfussenegger/nvim-lint" })
vim.pack.add({ "gh:nvim-mini/mini.surround" })
vim.pack.add({ "gh:ThePrimeagen/refactoring.nvim" })
vim.pack.add({ "gh:nvim-treesitter/nvim-treesitter" })
vim.pack.add({ "gh:tpope/vim-dadbod", "gh:kristijanhusak/vim-dadbod-completion" })
-- vim.pack.add({ ("file://%s/projects/exec.nvim"):format(vim.env.HOME) }) -- local plugin

-- vim.lsp setup
-- stylua: ignore
vim.lsp.enable({ "clangd", "gopls", "zls", "lua_ls", "basedpyright", "tsc", "tailwind", "emmet_ls", "astro-ls", "tinymist" })
vim.lsp.codelens.enable() -- use `grx` for available codelens
vim.lsp.config("*", {
	capabilities = {
		textDocument = {
			foldingRange = { dynamicRegistration = false, lineFoldingOnly = true },
			semanticTokens = { multilineTokenSupport = true },
		},
	},
}) -- add capability to all clients

-- disable netrw plugin
vim.g.loaded_netrwPlugin = 1
vim.g.loaded_netrw = 1

-- keymaps
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")
vim.keymap.set("n", "J", "mzJ`z") -- no cursor pos change with J
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")
vim.keymap.set("i", "<C-l>", "<Del>")
vim.keymap.set("n", "<leader>tn", "<cmd>lua vim.cmd.edit(vim.fn.tempname())<cr>") -- temporary file
vim.keymap.set({ "n", "x" }, "grc", vim.lsp.document_color.color_presentation)
vim.keymap.set("n", "<leader>ih", function()
	vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end)
