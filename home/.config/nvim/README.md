# Neovim with vim.pack

This is the default Neovim configuration and uses Neovim 0.12 or newer. The previous Lazy-based config is available as `nvim_lazy`.

Run this configuration with `nvim`. Start the previous configuration with `NVIM_APPNAME=nvim_lazy nvim`. The app name isolates configuration, data, and plugin state. First launch installs the listed plugins. Use `:packupdate` to review plugin updates; vim.pack records revisions in its lockfile.

Files under `lua/config/` separate options, keymaps, editor behavior, plugin setup, completion, LSP, formatting, and debugging.
