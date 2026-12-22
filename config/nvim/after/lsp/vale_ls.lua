-- Markdown only, and only in projects with a .vale.ini.
return {
  filetypes = { "markdown" },
  root_markers = { ".vale.ini" },
  workspace_required = true,
  init_options = { installVale = false }, -- Nix provides Vale
}
