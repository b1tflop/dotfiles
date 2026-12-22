require("nvim-autopairs").setup({ fast_wrap = {} })

require("blink.cmp").setup({
  -- "enter" provides <CR> accept, <C-Space> open, <C-e> cancel, <C-n>/<C-p> select and
  -- <C-b>/<C-f> scroll docs. <Tab> also moves through the menu, then through snippet fields.
  keymap = {
    preset = "enter",
    ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
    ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
  },

  completion = {
    -- Nothing is selected until you choose it, so <CR> on its own is always a new line.
    list = { selection = { preselect = false, auto_insert = true } },
    menu = { border = "rounded" },
    documentation = { auto_show = true, window = { border = "rounded" } },
  },

  sources = {
    default = { "lsp", "path", "snippets", "buffer" },
    providers = { buffer = { min_keyword_length = 3 } },
  },

  cmdline = { enabled = false },
})
