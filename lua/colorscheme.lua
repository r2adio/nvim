local lackluster = require("lackluster")

local color = lackluster.color -- blue, green, red, orange, black, lack, luster, gray1-9

lackluster.setup({
	tweak_syntax = {
		string = "default",
		-- string = "#a1b2c3", -- custom hexcode
		-- string = color.green, -- lackluster color
		string_escape = "default",
		comment = "#495057",
		builtin = "default", -- builtin modules and functions
		type = "default",
		keyword = "default",
		keyword_return = "default",
		keyword_exception = "default",
	},
})

vim.cmd.colorscheme("lackluster")
