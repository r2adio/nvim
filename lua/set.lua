vim.o.nu = true
vim.o.relativenumber = true

vim.opt.autocomplete = true
vim.opt.pumheight = 15
vim.opt.complete = ".,w,b"
vim.opt.completeopt = { "menuone", "noselect", "popup" }
vim.opt.shortmess:append("c") -- reduce completion-related messages

vim.opt.hlsearch = false
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.smartindent = true
vim.opt.termguicolors = true
vim.opt.list = true

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undofile = true
vim.opt.undodir = vim.fn.stdpath("state") .. "/undo"

vim.o.expandtab = true -- convert tabs to spaces
vim.o.shiftwidth = 2 -- the number of spaces inserted for each indentation
vim.o.softtabstop = 2 -- Number of spaces that a <Tab> counts for while editing
vim.o.tabstop = 2 -- insert 2 spaces for a tab

vim.o.scrolloff = 8
vim.o.numberwidth = 2 -- number column width (default 4)

vim.o.wrap = false
vim.o.conceallevel = 0 -- so that `` is visible in markdown files
vim.o.laststatus = 3 -- always and ONLY the last window

vim.opt.virtualedit = "block" -- allow cursor in visual block empty areas
vim.opt.exrc = true -- add .nvmrc
vim.opt.secure = true -- not run unsafe cmds from .nvmrc

-- tags, dict and thesaurus
vim.opt.tags = { "./tags", "tags" } --i_CTRL-X_CTRL-]
vim.opt.dictionary = { "/usr/share/dict/words", vim.fn.stdpath("config") .. "/dict/custom.dict" }

-- fold options
vim.o.foldmethod = "expr" -- with lsp+treesitter
vim.o.foldexpr = "v:lua.vim.lsp.foldexpr()" -- look for active lsp to fold
vim.o.foldlevel = 99 -- fold level stay open
vim.o.foldlevelstart = 99 -- applied only when opening a file

-- grep options
vim.o.grepprg = "rg --vimgrep --no-heading --smart-case --hidden --glob '!.git'"
vim.o.grepformat = "%f:%l:%c:%m"

-- find function
-- vim.o.findfunc = function(cmdarg)
-- 	local files = vim.fn.systemlist({ "rg", "--files", "--hidden", "-g", "!.git" })
-- 	return vim.tbl_filter(function(file)
-- 		return file:lower():find(cmdarg:lower(), 1, true) ~= nil
-- 	end, files)
-- end
vim.o.findfunc = function(cmdarg, cmdcomplete)
	local fnames = vim.fn.systemlist("git ls-files")
	return vim.tbl_filter(function(v)
		return v:lower():find(cmdarg:lower(), 1, true) ~= nil
	end, fnames)
end
-- vim.opt.iskeyword:append("-")

vim.opt.diffopt = {
	"internal",
	"filler", -- Keep sync lines visible
	"closeoff", -- Turn off diff mode if one window closes
	"linematch:60", -- Enable precise sub-line matching (Neovim exclusive)
	"algorithm:histogram", -- Use a smarter diffing algorithm (much better than default)
	"context:5", -- Number of context lines to show around changes
}

-- wiki.vim
vim.g.wiki_root = "~/wiki"
vim.g.wiki_filetypes = { "txt", "adoc" }
vim.g.wiki_journal = { date_format = { daily = "%Y/%m/%d", weekly = "%Y/week_%V", monthly = "%Y/%m/summary" } }
