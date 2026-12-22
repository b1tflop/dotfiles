local map = vim.keymap.set

-- GitHub Enterprise servers, from GITHUB_ENTERPRISE_URL (comma-separated, for example
-- https://github.example.com). It is read from the environment so internal hostnames stay out
-- of this repository. github.com needs no setup.
local enterprise_urls = {}
for url in vim.gsplit(vim.env.GITHUB_ENTERPRISE_URL or "", ",", { trimempty = true }) do
  table.insert(enterprise_urls, (vim.trim(url):gsub("/+$", "")))
end

-- The Enterprise hostname used by the current repository's remotes, or "" for github.com.
local function enterprise_host()
  if #enterprise_urls == 0 then
    return ""
  end
  local remotes = vim.system({ "git", "remote", "-v" }, { text = true }):wait().stdout or ""
  for _, url in ipairs(enterprise_urls) do
    local host = url:gsub("^%a+://", ""):gsub("/.*$", "")
    if host ~= "" and remotes:find(host, 1, true) then
      return host
    end
  end
  return ""
end

require("gitsigns").setup({
  signs = {
    add = { text = "+" },
    change = { text = "~" },
    delete = { text = "_" },
    topdelete = { text = "‾" },
    changedelete = { text = "~" },
  },
})

-- Fugitive and Rhubarb
if #enterprise_urls > 0 then
  vim.g.github_enterprise_urls = enterprise_urls
end

map("n", "<leader>gs", "<cmd>Git<CR>", { desc = "Git status" })
map("n", "<leader>gd", "<cmd>Gvdiffsplit<CR>", { desc = "Diff against index" })
map("n", "<leader>go", "<cmd>.GBrowse<CR>", { desc = "Open line on GitHub" })
map("x", "<leader>go", ":GBrowse<CR>", { desc = "Open selection on GitHub" })
map("n", "<leader>gy", "<cmd>.GBrowse!<CR>", { desc = "Copy GitHub link to line" })
map("x", "<leader>gy", ":GBrowse!<CR>", { desc = "Copy GitHub link to selection" })

-- Octo is set up the first time it is used, because it calls out to `gh` and has to know which
-- server the current repository belongs to.
local function setup_octo()
  require("octo").setup({
    picker = "telescope",
    enable_builtin = true,
    github_hostname = enterprise_host(),
    -- Plain-text markers in place of Nerd Font icons.
    user_icon = "@",
    ghost_icon = "@",
    copilot_icon = "@",
    dependabot_icon = "@",
    reaction_viewer_hint_icon = "* ",
    outdated_icon = "[outdated] ",
    resolved_icon = "[resolved] ",
    use_timeline_icons = false,
    timeline_marker = "-",
    left_bubble_delimiter = "",
    right_bubble_delimiter = "",
    file_panel = { icons = false },
  })
end

-- A stand-in for :Octo that is replaced by the real command on first use.
vim.api.nvim_create_user_command("Octo", function(command)
  vim.api.nvim_del_user_command("Octo")
  setup_octo()
  vim.cmd.Octo({ args = command.fargs })
end, { nargs = "*", desc = "GitHub issues and pull requests" })

map("n", "<leader>gp", "<cmd>Octo pr<CR>", { desc = "Open this branch's PR" })
map("n", "<leader>gP", "<cmd>Octo pr list<CR>", { desc = "Pick a PR" })
map("n", "<leader>gr", "<cmd>Octo review browse<CR>", { desc = "Browse PR diff and threads" })
map("n", "<leader>gR", "<cmd>Octo review<CR>", { desc = "Start or resume a review" })
