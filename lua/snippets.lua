local snip_dir = vim.fn.stdpath("config") .. "/snippets"
local cache = {}

-- Load and cache a snippet file (e.g., "all.lua" or "lua.lua")
local function load_snip_file(name)
	if cache[name] then
		return cache[name]
	end
	local path = snip_dir .. "/" .. name .. ".lua"
	if vim.fn.filereadable(path) == 1 then
		local ok, data = pcall(dofile, path)
		if ok and type(data) == "table" then
			cache[name] = data
			return data
		end
	end
	cache[name] = {}
	return cache[name]
end

-- Custom completefunc (<C-x><C-u>)
function _G.snippet_complete(findstart, base)
	if findstart == 1 then
		local line = vim.api.nvim_get_current_line()
		local col = vim.api.nvim_win_get_cursor(0)[2]
		local start = line:sub(1, col):find("%S+$")
		return start and (start - 1) or col
	end

	local ft = vim.bo.filetype
	local pool = vim.tbl_extend("force", load_snip_file("all"), load_snip_file(ft))
	local matches = {}

	for trigger, body in pairs(pool) do
		if vim.startswith(trigger, base) then
			-- Evaluate if body is a function, otherwise use string directly
			local resolved = type(body) == "function" and body() or body
			local preview = resolved:gsub("%${%d+:([^}]+)}", "%1"):gsub("%$%d+", "")
			table.insert(matches, {
				word = trigger,
				kind = "Snippet",
				menu = "[Snip]",
				-- info = resolved,
				info = preview,
				user_data = { snippet = resolved },
			})
		end
	end
	return matches
end

vim.o.completefunc = "v:lua.snippet_complete"

-- Expand snippet on selection
vim.api.nvim_create_autocmd("CompleteDone", {
	callback = function()
		local item = vim.v.completed_item
		local snip = item and item.user_data and item.user_data.snippet
		if not snip then
			return
		end

		local row, col = unpack(vim.api.nvim_win_get_cursor(0))
		local line = vim.api.nvim_get_current_line()
		local new_line = line:sub(1, col - #item.word) .. line:sub(col + 1)
		vim.api.nvim_set_current_line(new_line)
		vim.api.nvim_win_set_cursor(0, { row, col - #item.word })

		vim.snippet.expand(snip)
	end,
})
