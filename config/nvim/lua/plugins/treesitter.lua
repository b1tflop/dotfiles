-- Parsers and queries come from Nix, so there is nothing to install or compile here. This turns
-- on highlighting in every buffer that has a parser.
vim.api.nvim_create_autocmd("FileType", {
  desc = "Start Tree-sitter highlighting",
  group = vim.api.nvim_create_augroup("treesitter", { clear = true }),
  callback = function(args)
    local language = vim.treesitter.language.get_lang(args.match)
    if language and vim.treesitter.language.add(language) then
      vim.treesitter.start(args.buf, language)
    end
  end,
})
