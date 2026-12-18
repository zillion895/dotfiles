-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
-- custom user rebinds
vim.keymap.set("i", "<S-CR>", "<Right>", { noremap = true, silent = true })
vim.opt.clipboard = "unnamedplus"

-- custom user rebinds
