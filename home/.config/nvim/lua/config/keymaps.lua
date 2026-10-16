vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic quickfix list" })
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
for key, direction in pairs({ left = "h", right = "l", up = "k", down = "j" }) do
	vim.keymap.set("n", "<" .. key .. ">", '<cmd>echo "Use ' .. direction .. ' to move!!"<CR>')
end
for key in pairs({ h = true, j = true, k = true, l = true }) do
	vim.keymap.set("n", "<C-" .. key .. ">", "<C-w><C-" .. key .. ">", { desc = "Move focus " .. key })
end
