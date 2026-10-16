local builtin = require("telescope.builtin")
local maps = {
	["<leader>sh"] = { builtin.help_tags, "Search help" },
	["<leader>sk"] = { builtin.keymaps, "Search keymaps" },
	["<leader>sf"] = { builtin.find_files, "Search files" },
	["<leader>ss"] = { builtin.builtin, "Search pickers" },
	["<leader>sw"] = { builtin.grep_string, "Search current word" },
	["<leader>sg"] = { builtin.live_grep, "Search by grep" },
	["<leader>sd"] = { builtin.diagnostics, "Search diagnostics" },
	["<leader>sr"] = { builtin.resume, "Resume search" },
	["<leader>s."] = { builtin.oldfiles, "Recent files" },
	["<leader>sc"] = { builtin.commands, "Search commands" },
	["<leader><leader>"] = { builtin.buffers, "Find existing buffers" },
}
for lhs, item in pairs(maps) do
	vim.keymap.set("n", lhs, item[1], { desc = item[2] })
end
vim.keymap.set({ "n", "v" }, "<leader>sw", builtin.grep_string, { desc = "Search current word" })
vim.keymap.set("n", "<leader>/", function()
	builtin.current_buffer_fuzzy_find(require("telescope.themes").get_dropdown({ winblend = 10, previewer = false }))
end, { desc = "Search current buffer" })
vim.keymap.set("n", "<leader>s/", function()
	builtin.live_grep({ grep_open_files = true, prompt_title = "Live Grep in Open Files" })
end, { desc = "Search open files" })
vim.keymap.set("n", "<leader>sn", function()
	builtin.find_files({ cwd = vim.fn.stdpath("config") })
end, { desc = "Search Neovim files" })

vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("user-telescope-lsp", { clear = true }),
	callback = function(ev)
		local maps = {
			grr = { builtin.lsp_references, "Goto references" },
			gri = { builtin.lsp_implementations, "Goto implementation" },
			grd = { builtin.lsp_definitions, "Goto definition" },
			gO = { builtin.lsp_document_symbols, "Document symbols" },
			gW = { builtin.lsp_dynamic_workspace_symbols, "Workspace symbols" },
			grt = { builtin.lsp_type_definitions, "Goto type definition" },
		}
		for lhs, item in pairs(maps) do
			vim.keymap.set("n", lhs, item[1], { buffer = ev.buf, desc = item[2] })
		end
	end,
})
