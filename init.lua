vim.loader.enable()
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.g.have_nerd_font = true

require("config.options")
require("config.autocmds")
require("config.keymaps")
require("config.lazy_load").setup()
require("config.lazy")
