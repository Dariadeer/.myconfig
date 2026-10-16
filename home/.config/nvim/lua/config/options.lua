local o, opt = vim.o, vim.opt
o.number, o.relativenumber, o.mouse, o.showmode = true, true, "a", false
o.breakindent, o.undofile, o.ignorecase, o.smartcase = true, true, true, true
o.signcolumn, o.updatetime, o.timeoutlen = "yes", 250, 300
o.splitright, o.splitbelow = true, true
o.tabstop, o.shiftwidth, o.softtabstop, o.expandtab, o.autoindent = 4, 4, 4, true, true
o.list, o.inccommand, o.cursorline, o.scrolloff, o.confirm = true, "split", true, 10, true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
opt.termguicolors = true
vim.schedule(function()
	o.clipboard = "unnamedplus"
end)
