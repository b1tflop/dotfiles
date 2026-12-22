local opt = vim.opt

-- Interface
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.wrap = false
opt.pumheight = 12
opt.laststatus = 3
opt.showmode = false
opt.splitbelow = true
opt.splitright = true

-- Indentation
opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.softtabstop = 4
opt.smartindent = true
opt.breakindent = true

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.inccommand = "split"

-- Files
opt.undofile = true
opt.swapfile = false
opt.writebackup = false
opt.confirm = true

-- Behaviour
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.spelllang = { "en_gb" }
opt.updatetime = 250
opt.timeoutlen = 400
