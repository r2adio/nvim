local gen_loader = require("mini.snippets").gen_loader
require("mini.snippets").setup({
	snippets = {
		gen_loader.from_file(vim.fn.stdpath("config") .. "/snippets/all.lua"),
		gen_loader.from_lang(),
	},
})

require("mini.surround").setup()
