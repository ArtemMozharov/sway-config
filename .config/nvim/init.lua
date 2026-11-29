-- Initialize the Wayland clipboard provider before plugins can inspect it.
vim.g.clipboard = "wl-copy"
vim.opt.clipboard = "unnamedplus"

-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

-- LazyVim initializes options during startup, so set this after its setup.
vim.opt.clipboard = "unnamedplus"
