vim.api.nvim_create_user_command("G", "!git <args>", { nargs = "*", complete = "file" })
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking text",
	group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
	callback = function()
		vim.hl.hl_op({ higroup = "IncSearch", timeout = 50 })
	end,
}) --highlight when yanking text

vim.api.nvim_create_autocmd("BufReadPost", {
	callback = function(ev)
		local root = vim.fs.root(ev.buf, { ".git", "Makefile" })
		if root then
			vim.cmd.bcd(root)
		end
	end,
}) -- automatically change bcd

local last_m ---@type vim.event.cmdatom.data?
vim.api.nvim_create_autocmd("CmdAtom", {
	callback = function(ev)
		local motion = ev.data.moved or ev.match == "motion" -- Skip edits, and the "," mapping itself.
		if motion and not (ev.data.changed or ev.data.lhs == ",") then
			last_m = ev.data
		end
	end,
})
vim.keymap.set("n", ",", function()
	vim.schedule(function() -- CmdAtom is deferred; schedule the replay, in case "," follows a motion.
		if last_m then
			vim.api.nvim_feedkeys(last_m.keys or last_m.lhs, last_m.keys and "n" or "m", false)
		end
	end)
end)

local last_e ---@type vim.event.cmdatom.data?
vim.api.nvim_create_autocmd("CmdAtom", {
	callback = function(ev)
		local is_redo_or_undo = ev.data.changed and (ev.data.undoseq or 0) <= (vim.b[ev.buf].maxseq or 0)
		vim.b[ev.buf].maxseq = math.max(vim.b[ev.buf].maxseq or 0, ev.data.undoseq or 0)
		if ev.data.changed and not is_redo_or_undo and ev.data.lhs ~= "." then
			last_e = ev.data
		end
	end,
})
vim.keymap.set("n", ".", function()
	local mc = vim.api.nvim_create_namespace("nvim.multicursor") -- Multicursors: degrade to builtin "." (cascades).
	if #vim.api.nvim_buf_get_extmarks(0, mc, 0, -1, { limit = 1 }) > 0 then
		vim.api.nvim_feedkeys(".", "n", false)
		return
	end
	vim.schedule(function() -- CmdAtom is deferred; schedule the replay, in case "." follows an edit.
		if last_e then
			vim.api.nvim_feedkeys(last_e.keys or last_e.lhs, last_e.keys and "n" or "m", false)
		end
	end)
end)

-- Track the last 20 atoms.
local atom_ring = {} ---@type vim.event.cmdatom.data[]
vim.api.nvim_create_autocmd("CmdAtom", {
	callback = function(ev)
		if ev.data.lhs ~= " " and vim.fn.getcmdwintype() == "" then -- Skip this mapping itself, and cmdwin edits.
			atom_ring[#atom_ring + 1] = ev.data
			if #atom_ring > 20 then
				table.remove(atom_ring, 1)
			end
		end
	end,
})
-- [count]<space> shows a cmdwin where the user can edit/save the last [count] atoms as a "macro".
-- <space> (no count) replays it.
vim.keymap.set("n", "<Space>", function()
	local count = vim.v.count
	vim.schedule(function() -- CmdAtom is deferred; schedule it so pending events land in the ring first.
		count = math.min(count, #atom_ring)
		if count == 0 then -- Replay the saved macro.
			for _, step in ipairs(vim.g.atom_macro or {}) do
				vim.api.nvim_feedkeys(vim.keycode(step.keys or step.lhs), step.keys and "n" or "m", false)
			end
			return
		end
		local parts = {}
		for i = #atom_ring - count + 1, #atom_ring do
			local a = atom_ring[i]
			local keys = a.keys or ("%s%s"):format(a.count or "", a.lhs)
			local field = a.keys and "keys" or "lhs"
			parts[#parts + 1] = ("{%s=%q},"):format(field, vim.fn.keytrans(keys))
		end
		local cmd = ("lua vim.g.atom_macro = { %s }"):format(table.concat(parts, " "))
		-- Draft it on the cmdline; CTRL-F opens the cmdwin to edit it.
		vim.api.nvim_feedkeys((":%s%s"):format(cmd, vim.keycode("<C-f>")), "n", false)
	end)
end)
