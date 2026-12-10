vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

vim.keymap.set("n", "J", "mzJ`z") -- no cursor pos change with J
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- to paste value stored in a register `say t`: "tp
-- vim.keymap.set("x", "<leader>p", [["_dP]]), P in vmode does it natively
-- vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]]), just use this: `V "+y\/"*y `
-- vim.keymap.set({ "n", "v" }, "<leader>d", '"_d'), black hole delete register: `V "_d`

vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])
vim.keymap.set("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true })

vim.keymap.set("i", "<C-l>", "<Del>")

vim.keymap.set("n", "<leader>tn", "<cmd>lua vim.cmd.edit(vim.fn.tempname())<cr>") -- temporary file
