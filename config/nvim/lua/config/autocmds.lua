local group = vim.api.nvim_create_augroup("config", { clear = true })

vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Flash yanked text",
  group = group,
  callback = function()
    vim.hl.on_yank({ timeout = 180 })
  end,
})

vim.api.nvim_create_autocmd("BufReadPost", {
  desc = "Return to the last cursor position",
  group = group,
  callback = function(args)
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
    if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(args.buf) then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

vim.api.nvim_create_autocmd("TermOpen", {
  desc = "Hide line numbers in terminals",
  group = group,
  callback = function()
    vim.opt_local.number = false
    vim.opt_local.relativenumber = false
    vim.opt_local.signcolumn = "no"
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  desc = "Close read-only windows with q",
  group = group,
  pattern = { "help", "man", "qf", "checkhealth" },
  callback = function(args)
    vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = args.buf, desc = "Close window" })
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  desc = "Wrap and spell-check prose",
  group = group,
  pattern = { "gitcommit", "markdown" },
  callback = function(args)
    vim.opt_local.wrap = true
    -- CSpell checks Markdown in projects that configure it (plugins/lint.lua).
    local uses_cspell = args.match == "markdown" and require("config.cspell").root(args.buf)
    vim.opt_local.spell = not uses_cspell
  end,
})
