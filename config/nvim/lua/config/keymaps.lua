-- General mappings. LSP mappings are in config/lsp.lua and plugin mappings sit next to each
-- plugin's setup in lua/plugins/.
local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })
map("n", "<leader>w", "<cmd>write<CR>", { desc = "Write file" })
map("n", "<leader>q", "<cmd>quit<CR>", { desc = "Quit window" })
map("n", "<leader>Q", "<cmd>qall<CR>", { desc = "Quit Neovim" })
map("n", "<leader>e", "<cmd>Explore<CR>", { desc = "File explorer" })

-- Windows
map("n", "<C-h>", "<C-w>h", { desc = "Focus left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Focus lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Focus upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Focus right window" })
map("n", "<C-Up>", "<cmd>resize +2<CR>", { desc = "Increase window height" })
map("n", "<C-Down>", "<cmd>resize -2<CR>", { desc = "Decrease window height" })
map("n", "<C-Left>", "<cmd>vertical resize -2<CR>", { desc = "Decrease window width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<CR>", { desc = "Increase window width" })

-- Buffers
map("n", "<S-h>", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
map("n", "<S-l>", "<cmd>bnext<CR>", { desc = "Next buffer" })
map("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "Delete buffer" })

-- Moving and indenting selections
map("x", "J", ":move '>+1<CR>gv=gv", { desc = "Move selection down", silent = true })
map("x", "K", ":move '<-2<CR>gv=gv", { desc = "Move selection up", silent = true })
map("x", "<", "<gv", { desc = "Indent left" })
map("x", ">", ">gv", { desc = "Indent right" })

-- Diagnostics. Neovim already maps ]d and [d; config/lsp.lua makes them open the message.
map("n", "<leader>dd", vim.diagnostic.open_float, { desc = "Line diagnostics" })
map("n", "<leader>dl", vim.diagnostic.setloclist, { desc = "Diagnostics list" })

-- Terminal
local function terminal(split)
  return function()
    vim.cmd(split)
    vim.cmd.terminal()
    vim.cmd.startinsert()
  end
end

map("n", "<leader>tt", terminal("botright 12split"), { desc = "Terminal at the bottom" })
map("n", "<leader>tv", terminal("vsplit"), { desc = "Terminal in a vertical split" })
map("n", "<leader>th", terminal("split"), { desc = "Terminal in a horizontal split" })
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Leave terminal mode" })
