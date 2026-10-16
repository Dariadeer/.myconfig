return {
	notify_on_error = false,
	format_on_save = function(bufnr)
		if vim.bo[bufnr].filetype == "c" or vim.bo[bufnr].filetype == "cpp" then
			return nil
		end
		return { timeout_ms = 500, lsp_format = "fallback" }
	end,
	formatters_by_ft = { lua = { "stylua" }, python = { "isort", "black" } },
}
