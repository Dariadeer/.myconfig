-- LSP servers are enabled explicitly below. Avoid auto-enabling stale installs
-- such as OmniSharp after switching C# to Roslyn.
require("mason-lspconfig").setup({ automatic_enable = false })
local servers = {
	rust_analyzer = {},
	clangd = {},
	gopls = {},
	pyright = {},
	ts_ls = {},
	jdtls = {},
	omnisharp = {
		settings = {
			["omnisharp"] = {
				["dotnet"] = {
					["completion"] = {
						["showCompletionItemsFromUnimportedNamespaces"] = true,
					},
				},
			},
		},
	},
	-- roslyn_ls = {},
	stylua = {},
	lua_ls = {
		on_init = function(client)
			local folders = client.workspace_folders
			if folders then
				local path = folders[1].name
				if
					path ~= vim.fn.stdpath("config")
					and (vim.uv.fs_stat(path .. "/.luarc.json") or vim.uv.fs_stat(path .. "/.luarc.jsonc"))
				then
					return
				end
			end
			client.config.settings.Lua = vim.tbl_deep_extend("force", client.config.settings.Lua or {}, {
				runtime = { version = "LuaJIT", path = { "lua/?.lua", "lua/?/init.lua" } },
				workspace = { checkThirdParty = false, library = vim.api.nvim_get_runtime_file("", true) },
			})
		end,
		settings = { Lua = {} },
	},
}
require("mason-tool-installer").setup({ ensure_installed = vim.tbl_keys(servers) })
for name, config in pairs(servers) do
	vim.lsp.config(name, config)
	vim.lsp.enable(name)
end

vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("user-lsp-attach", { clear = true }),
	callback = function(ev)
		local function map(lhs, rhs, desc, mode)
			vim.keymap.set(mode or "n", lhs, rhs, { buffer = ev.buf, desc = "LSP: " .. desc })
		end
		map("grn", vim.lsp.buf.rename, "Rename")
		map("gra", vim.lsp.buf.code_action, "Code action", { "n", "x" })
		map("grD", vim.lsp.buf.declaration, "Declaration")
		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		if client and client:supports_method("textDocument/documentHighlight", ev.buf) then
			local group = vim.api.nvim_create_augroup("user-lsp-highlight-" .. ev.buf, { clear = true })
			vim.api.nvim_create_autocmd(
				{ "CursorHold", "CursorHoldI" },
				{ group = group, buffer = ev.buf, callback = vim.lsp.buf.document_highlight }
			)
			vim.api.nvim_create_autocmd(
				{ "CursorMoved", "CursorMovedI" },
				{ group = group, buffer = ev.buf, callback = vim.lsp.buf.clear_references }
			)
			vim.api.nvim_create_autocmd("LspDetach", {
				group = group,
				buffer = ev.buf,
				callback = function()
					vim.lsp.buf.clear_references()
					vim.api.nvim_clear_autocmds({ group = group, buffer = ev.buf })
				end,
			})
		end
		if client and client:supports_method("textDocument/inlayHint", ev.buf) then
			map("<leader>th", function()
				vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf }))
			end, "Toggle inlay hints")
		end
	end,
})
