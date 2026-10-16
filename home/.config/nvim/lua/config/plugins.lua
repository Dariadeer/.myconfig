-- vim.pack requires Neovim 0.12+. Its data and lockfile are isolated by app name.
vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local data = ev.data
		if data.spec.name == "telescope-fzf-native.nvim" and (data.kind == "install" or data.kind == "update") then
			local result = vim.system({ "make" }, { cwd = data.path }):wait()
			if result.code ~= 0 then
				vim.notify("Failed to build telescope-fzf-native.nvim", vim.log.levels.ERROR)
			end
		end
	end,
})

vim.pack.add({
	"https://github.com/NMAC427/guess-indent.nvim",
	"https://github.com/lewis6991/gitsigns.nvim",
	"https://github.com/folke/which-key.nvim",
	"https://github.com/nvim-telescope/telescope.nvim",
	"https://github.com/nvim-lua/plenary.nvim",
	{ src = "https://github.com/nvim-telescope/telescope-fzf-native.nvim", name = "telescope-fzf-native.nvim" },
	"https://github.com/nvim-telescope/telescope-ui-select.nvim",
	"https://github.com/nvim-tree/nvim-web-devicons",
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/mason-org/mason-lspconfig.nvim",
	"https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
	"https://github.com/j-hui/fidget.nvim",
	-- The config below follows the Blink 1.x API used by the original Lazy setup.
	{ src = "https://github.com/saghen/blink.cmp", version = "v1.9.1" },
	"https://github.com/L3MON4D3/LuaSnip",
	"https://github.com/stevearc/conform.nvim",
	"https://github.com/folke/tokyonight.nvim",
	{
		src = "https://github.com/oxidescheme/nvim",
		name = "oxide",
	},
	-- { src = "https://github.com/rose-pine/neovim", name = "rose-pine" },
	-- "https://github.com/catppuccin/nvim",
	"https://github.com/folke/todo-comments.nvim",
	"https://github.com/nvim-mini/mini.nvim",
	"https://github.com/nvim-treesitter/nvim-treesitter",
	"https://github.com/windwp/nvim-autopairs",
	"https://github.com/nvim-neo-tree/neo-tree.nvim",
	"https://github.com/MunifTanjim/nui.nvim",
	"https://github.com/mfussenegger/nvim-dap",
	"https://github.com/rcarriga/nvim-dap-ui",
	"https://github.com/nvim-neotest/nvim-nio",
	"https://github.com/jay-babu/mason-nvim-dap.nvim",
	"https://github.com/leoluz/nvim-dap-go",
	"https://github.com/theHamsta/nvim-dap-virtual-text",
})

require("guess-indent").setup({})
require("gitsigns").setup(require("config.gitsigns"))
require("which-key").setup({
	delay = 0,
	icons = { mappings = vim.g.have_nerd_font },
	spec = {
		{ "<leader>s", group = "[S]earch", mode = { "n", "v" } },
		{ "<leader>t", group = "[T]oggle" },
		{ "<leader>h", group = "Git [H]unk", mode = { "n", "v" } },
		{ "gr", group = "LSP Actions", mode = "n" },
	},
})

require("telescope").setup({ extensions = { ["ui-select"] = { require("telescope.themes").get_dropdown() } } })
pcall(require("telescope").load_extension, "fzf")
pcall(require("telescope").load_extension, "ui-select")
require("config.telescope")
require("mason").setup()
require("fidget").setup({})
require("todo-comments").setup({ signs = false })
require("conform").setup(require("config.format"))
require("mini.ai").setup({ n_lines = 500 })
require("mini.surround").setup()
local statusline = require("mini.statusline")
statusline.setup({ use_icons = vim.g.have_nerd_font })
statusline.section_filename = function()
	return vim.fn.expand("%:.")
end
statusline.section_diff = function()
	return ""
end
statusline.section_diagnostics = function()
	return ""
end
statusline.section_fileinfo = function()
	return vim.bo.filetype
end
statusline.section_location = function()
	return "%2l:%-2v"
end

require("nvim-treesitter").install({
	"bash",
	"c",
	"diff",
	"html",
	"lua",
	"luadoc",
	"markdown",
	"markdown_inline",
	"query",
	"vim",
	"vimdoc",
})
vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("user-treesitter", { clear = true }),
	callback = function(args)
		local language = vim.treesitter.language.get_lang(args.match)
		if language and vim.treesitter.language.add(language) then
			vim.treesitter.start(args.buf, language)
			vim.bo[args.buf].indentexpr = ""
		end
	end,
})
vim.g.python_indent =
	{ open_paren = "shiftwidth()", nested_paren = "shiftwidth()", closed_paren_align_last_line = false }
require("nvim-autopairs").setup()
require("neo-tree").setup({
	filesystem = { window = { mappings = { ["<leader>e"] = "close_window" } } },
	default_component_configs = {
		icon = { default = "*" },
		git_status = {
			symbols = {
				added = "✚",
				deleted = "✖",
				modified = "M",
				renamed = "R",
				untracked = "U",
				ignored = "I",
				unstaged = "U",
				staged = "S",
				conflict = "C",
			},
			align = "right",
		},
	},
})
vim.keymap.set("n", "<leader>e", "<cmd>Neotree reveal<CR>", { desc = "NeoTree reveal", silent = true })
require("tokyonight").setup({ styles = { comments = { italic = false } } })
-- require("rose-pine").setup({
-- 	variant = "main",
-- 	styles = { transparency = true },
-- })
-- vim.cmd.colorscheme("rose-pine")
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
-- require("catppuccin").setup({ flavour = "mocha" })
vim.cmd.colorscheme("oxide")

require("config.completion")
require("config.editor")
require("config.lsp")
require("config.debug")
