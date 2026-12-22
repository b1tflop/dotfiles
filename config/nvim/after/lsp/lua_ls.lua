-- Set up for editing Neovim config. A project's own .luarc.json takes priority.
return {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      workspace = { checkThirdParty = false, library = { vim.env.VIMRUNTIME } },
      completion = { callSnippet = "Replace" },
      telemetry = { enable = false },
    },
  },
}
