
-- Set before anything else, because mappings read the leader when they are created.
vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.lsp")

require("plugins.colorscheme")
require("plugins.interface")
require("plugins.telescope")
require("plugins.treesitter")
require("plugins.completion")
require("plugins.git")
require("plugins.lint")
