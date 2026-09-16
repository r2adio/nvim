vim.cmd.colorscheme("monotone")

local transparent_groups = {
	"Normal",
	"NormalNC",
	"NormalFloat",
	"EndOfBuffer",
	"FloatBorder",
	"SignColumn",
	"LineNr",
	"CursorLine",
	"CursorLineNr",
	-- "StatusLine",
	-- "StatusLineNC",
	"TabLine",
	"TabLineFill",
	"TelescopeNormal",
	"TelescopeBorder",
	"ToggleTermNormal",
	"ToggleTermNormalFloat",
	"WinSeparator",
	"VertSplit",
}
local function apply_transparency()
	for _, group in ipairs(transparent_groups) do
		local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
		hl.bg = nil
		hl.ctermbg = nil
		vim.api.nvim_set_hl(0, group, hl --[[@as vim.api.keyset.highlight]])
	end
end
apply_transparency()
vim.api.nvim_create_autocmd("ColorScheme", { pattern = "*", callback = apply_transparency })
