# Neovim, managed by Home Manager.
#
# Nix decides what is installed: Neovim, plugins, Tree-sitter parsers, language servers and
# command-line tools, all pinned by flake.lock. The Lua files next to this one only configure them.
#
#   init.lua      entry point; lists every module that gets loaded
#   lua/config/   editor behaviour: options, keymaps, autocommands, LSP
#   lua/plugins/  one file per plugin or group of related plugins
#   after/lsp/    optional settings for individual language servers
{ lib, pkgs, ... }:

let
  # The language registry. Each line installs a server and enables it in Neovim, so adding a
  # language is one line:
  #
  #   zls = pkgs.zls;
  #
  # The name on the left is Neovim's name for the server (see :help lspconfig-all). To change a
  # server's settings, add after/lsp/<name>.lua. Highlighting needs nothing here: every
  # Tree-sitter parser is already installed.
  languageServers = {
    clangd = pkgs.clang-tools;
    cssls = pkgs.vscode-langservers-extracted;
    dockerls = pkgs.dockerfile-language-server;
    gopls = pkgs.gopls;
    html = pkgs.vscode-langservers-extracted;
    jsonls = pkgs.vscode-langservers-extracted;
    lua_ls = pkgs.lua-language-server;
    marksman = pkgs.marksman;
    nixd = pkgs.nixd;
    pyright = pkgs.pyright;
    rust_analyzer = pkgs.rust-analyzer;
    taplo = pkgs.taplo;
    ts_ls = pkgs.typescript-language-server;
    vale_ls = pkgs.vale-ls;
    yamlls = pkgs.yaml-language-server;
  };

  # Programs that plugins and servers call.
  tools = with pkgs; [
    cspell # spelling in projects with a CSpell config
    fd # Telescope: find files
    gh # Octo
    nixfmt # nixd: format Nix files
    ripgrep # Telescope: live grep
    vale # vale_ls; also needed to run `vale sync`
  ];
in
{
  programs.neovim = {
    enable = true;
    defaultEditor = true;

    # No plugin here needs these language hosts.
    withPython3 = false;
    withRuby = false;

    # These go at the end of Neovim's PATH, so versions from a project's dev shell win.
    extraPackages = lib.unique (lib.attrValues languageServers) ++ tools;

    plugins = with pkgs.vimPlugins; [
      # Interface
      vague-nvim
      lualine-nvim
      which-key-nvim

      # Search
      telescope-nvim
      telescope-fzf-native-nvim
      plenary-nvim # used by Telescope and Octo

      # Languages
      nvim-lspconfig
      nvim-treesitter.withAllGrammars
      nvim-lint

      # Editing
      blink-cmp
      friendly-snippets
      nvim-autopairs

      # Git and GitHub
      gitsigns-nvim
      vim-fugitive
      vim-rhubarb
      octo-nvim
    ];

    initLua = ''
      ${builtins.readFile ./init.lua}
      -- Generated from languageServers in default.nix.
      vim.lsp.enable(${lib.generators.toLua { } (lib.attrNames languageServers)})
    '';
  };

  xdg.configFile = {
    "nvim/lua".source = ./lua;
    "nvim/after".source = ./after;
  };
}
