-- ~/.config/nvim/init.lua
-- Entry point only. Real config lives in lua/config/ and lua/plugins/.
vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.lazy")
