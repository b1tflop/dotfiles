{ pkgs, ... }:

{
  imports = [
    ./home/theme.nix
    ./home/hyprland.nix
    ./home/waybar.nix
    ./home/lock.nix
    ./home/apps.nix
    ./config/nvim
  ];

  home.username = "daniel";
  home.homeDirectory = "/home/daniel";
  home.stateVersion = "26.11";

  programs.bash = {
    enable = true;
    shellAliases = {
      btw = "echo I use nixos, btw";
    };
  };

  programs.git = {
    enable = true;
    settings.user = {
      name = "Daniel Doherty";
      email = "21028098+b1tflop@users.noreply.github.com";
    };
  };

  home.packages = with pkgs; [
    anki
    antigravity-cli
    claude-code
    fastfetch
    ffmpeg
    gcc
    gh
    go
    imagemagick
    markdownlint-cli
    mpv
    nil
    nixfmt
    nodejs
    mermaid-cli
    obs-studio
    openssl
    pcmanfm
    protonmail-desktop
    python3
    qbittorrent
    ripgrep
    rustup
    signal-desktop
    slack
    strawberry
    tree
    unrar
    unzip
    zotero
  ];
}
