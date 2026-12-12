vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking text",
	group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
	callback = function()
		vim.hl.hl_op({ higroup = "IncSearch", timeout = 50 })
	end,
}) --highlight when yanking text

vim.api.nvim_create_autocmd("BufReadPost", {
	pattern = "*",
	group = vim.api.nvim_create_augroup("RestoreCursorPosition", { clear = true }),
	callback = function()
		if vim.fn.line("'\"") > 0 and vim.fn.line("'\"") <= vim.fn.line("$") then
			vim.cmd('normal! g`"')
		end
	end,
}) -- return to last edit position when opening files

vim.api.nvim_create_autocmd("ColorScheme", {
	callback = function()
		local groups = {
			"DiagnosticUnderlineError",
			"DiagnosticUnderlineWarn",
			"DiagnosticUnderlineInfo",
			"DiagnosticUnderlineHint",
			"DiagnosticUnderlineOk",
		}
		for _, group in ipairs(groups) do
			local hl = vim.api.nvim_get_hl(0, { name = group })
			vim.api.nvim_set_hl(0, group, {
				sp = hl.sp,
				undercurl = true,
			})
		end
	end,
}) -- undercurl over underline for diagnostic lines

vim.api.nvim_create_autocmd("CompleteChanged", {
	group = vim.api.nvim_create_augroup("CompletionDocBorder", { clear = true }),
	callback = function()
		vim.schedule(function()
			local info = vim.fn.complete_info({ "selected", "preview_winid" })
			if
				info.preview_winid
				and info.preview_winid >= 0
				and vim.api.nvim_win_is_valid(info.preview_winid)
			then
				pcall(vim.api.nvim_win_set_config, info.preview_winid, { border = "single" })
			end
		end)
	end,
}) --style completion documentation window with a border

vim.api.nvim_create_autocmd({ "BufWritePre" }, {
	group = vim.api.nvim_create_augroup("auto_create_dir", { clear = true }),
	callback = function(event)
		if event.match:match("^%w%w+://") then
			return
		end
		local file = vim.loop.fs_realpath(event.match) or event.match
		vim.fn.mkdir(vim.fn.fnamemodify(file, ":p:h"), "p")
	end,
}) -- auto create dir when saving a file

local last ---@type vim.event.cmdatom.data?
vim.api.nvim_create_autocmd("CmdAtom", {
	callback = function(ev)
		-- Skip edits, and the "," mapping itself.
		local motion = ev.data.moved or ev.match == "motion"
		if motion or not (ev.data.changed or ev.data.lhs == ",") then
			last = ev.data
		end
	end,
})
vim.keymap.set("n", ",", function()
	-- CmdAtom is deferred; schedule the replay, in case "," follows a motion.
	vim.schedule(function()
		if last then
			vim.api.nvim_feedkeys(last.keys or last.lhs, last.keys and "n" or "m", false)
		end
	end)
end)
