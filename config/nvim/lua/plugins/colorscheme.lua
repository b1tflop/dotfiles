-- Vague, with the terminal's own background showing through.

require("vague").setup({
  transparent = true,
  bold = true,
  -- Vague's own italic option also covers strings, so it stays off and italics are added below
  -- for comments and keywords only.
  italic = false,
  on_highlights = function(highlights)
    for _, name in ipairs({
      "Comment",
      "SpecialComment",
      "Keyword",
      "Conditional",
      "Exception",
      "Include",
      "Label",
      "PreProc",
      "Repeat",
      "Statement",
      "@keyword.return",
    }) do
      if highlights[name] then
        highlights[name].italic = true
      end
    end
  end,
})

-- Groups that can keep a background of their own even with a transparent theme.
local transparent_groups = {
  "Normal",
  "NormalNC",
  "NormalFloat",
  "FloatBorder",
  "SignColumn",
  "FoldColumn",
  "EndOfBuffer",
  "LineNr",
  "CursorLineNr",
  "StatusLine",
  "StatusLineNC",
  "WinBar",
  "WinBarNC",
  "Pmenu",
  "PmenuSbar",
  "TelescopeNormal",
  "TelescopeBorder",
  "TelescopePromptNormal",
  "TelescopeResultsNormal",
  "TelescopePreviewNormal",
  "WhichKeyNormal",
}

vim.api.nvim_create_autocmd("ColorScheme", {
  desc = "Keep backgrounds transparent",
  group = vim.api.nvim_create_augroup("transparent_background", { clear = true }),
  callback = function()
    for _, name in ipairs(transparent_groups) do
      local highlight = vim.api.nvim_get_hl(0, { name = name, link = false })
      if next(highlight) then
        highlight.bg = nil
        highlight.ctermbg = nil
        vim.api.nvim_set_hl(0, name, highlight)
      end
    end
  end,
})

vim.cmd.colorscheme("vague")
