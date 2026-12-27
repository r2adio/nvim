require("nvim-treesitter").setup({ install_dir = vim.fn.stdpath("data") .. "/site" })

local lang = { "typescript", "python", "http", "typst" }
local extras = { "yaml", "json", "nix", "html", "xml" }
local parsers = vim.list_extend(vim.deepcopy(lang), extras)

require("nvim-treesitter").install(parsers)
