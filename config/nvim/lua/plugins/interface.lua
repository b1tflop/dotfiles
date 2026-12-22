require("lualine").setup({
  options = {
    globalstatus = true,
    component_separators = "|",
    section_separators = "",
  },
})

require("which-key").setup({
  preset = "modern",
  delay = 300,
  icons = { mappings = false },
  spec = {
    { "<leader>b", group = "buffer" },
    { "<leader>c", group = "code" },
    { "<leader>d", group = "diagnostics" },
    { "<leader>f", group = "find" },
    { "<leader>g", group = "git" },
    { "<leader>l", group = "lsp" },
    { "<leader>r", group = "rename" },
    { "<leader>t", group = "terminal" },
  },
})
