-- Separate Neovim 0.12+ configuration using the built-in vim.pack manager.
-- This is the default config (`nvim`); the previous Lazy config is `nvim_lazy`.
-- Also support loading this file directly with `nvim -u /path/to/init.lua`.
local config_dir = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h")
vim.opt.rtp:prepend(config_dir)

vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.g.have_nerd_font = true

require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.plugins")
