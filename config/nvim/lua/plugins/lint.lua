-- CSpell spelling checks for Markdown and YAML, only in projects with a CSpell config. Vale's
-- style checks come from the vale_ls language server instead.
local lint = require("lint")
local cspell = require("config.cspell")

local linter = vim.deepcopy(lint.linters.cspell)
linter.cmd = function()
  return cspell.command(0)
end
lint.linters.cspell = require("lint.util").wrap(linter, function(diagnostic)
  diagnostic.severity = vim.diagnostic.severity.WARN
  return diagnostic
end)

local function add_word_to_project()
  local word = vim.fn.expand("<cword>")
  local path = vim.fs.joinpath(cspell.root(0), ".cspell", "project-words.txt")
  local file, err = io.open(path, "a")
  if not file then
    vim.notify("Can't add word: " .. err, vim.log.levels.ERROR)
    return
  end
  file:write(word, "\n")
  file:close()
  vim.notify(("Added '%s' to .cspell/project-words.txt"):format(word))
  lint.try_lint("cspell")
end

local group = vim.api.nvim_create_augroup("cspell", { clear = true })

vim.api.nvim_create_autocmd("FileType", {
  desc = "Check spelling with CSpell",
  group = group,
  pattern = cspell.filetypes,
  callback = function(args)
    local buf = args.buf
    if not cspell.root(buf) then
      return
    end

    vim.keymap.set("n", "zg", add_word_to_project, {
      buffer = buf,
      desc = "Add word to CSpell project words",
    })

    vim.api.nvim_clear_autocmds({ group = group, buffer = buf })
    vim.api.nvim_create_autocmd({ "BufWritePost", "InsertLeave" }, {
      group = group,
      buffer = buf,
      callback = function()
        lint.try_lint("cspell")
      end,
    })

    vim.api.nvim_buf_call(buf, function()
      lint.try_lint("cspell")
    end)
  end,
})
