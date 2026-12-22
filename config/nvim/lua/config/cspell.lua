-- Finds projects that use CSpell. Shared by config/autocmds.lua and plugins/lint.lua.
local M = {}

M.filetypes = { "markdown", "yaml" }

local config_files = {
  ".cspell.json",
  ".cspell.jsonc",
  ".cspell.yaml",
  ".cspell.yml",
  ".cspell.config.yaml",
  ".cspell.config.yml",
  "cspell.json",
  "cspell.jsonc",
  "cspell.yaml",
  "cspell.yml",
  "cspell.config.json",
  "cspell.config.yaml",
  "cspell.config.yml",
}

-- The root of the CSpell project containing the buffer, or nil.
function M.root(buf)
  return vim.fs.root(buf, config_files)
end

-- The project's own CSpell if `npm install` has been run, so the editor agrees with CI.
-- Otherwise the one installed by Nix.
function M.command(buf)
  local root = M.root(buf)
  local project = root and vim.fs.joinpath(root, "node_modules", ".bin", "cspell")
  return project and vim.fn.executable(project) == 1 and project or "cspell"
end

return M
