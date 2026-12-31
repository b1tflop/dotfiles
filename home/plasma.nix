# KDE Plasma 6 desktop settings, managed by plasma-manager.
{ ... }:

let
  # Copy only the wallpaper file into the Nix store with string context.
  # Passing a bare path (./wallpapers/wallpaper.png) causes plasma-manager's
  # `toString` to emit an unmaterialized lazy-tree flake source path.
  wallpaper = builtins.path {
    path = ./wallpapers/wallpaper.png;
    name = "wallpaper.png";
  };
in
{
  programs.plasma = {
    enable = true;

    workspace.wallpaper = wallpaper;
    kscreenlocker.appearance.wallpaper = wallpaper;

    # Clean frosted-glass blur behind transparent windows (like Kitty).
    kwin.effects.blur = {
      enable = true;
      strength = 6;
      noiseStrength = 0;
    };

    # Make Kitty the default terminal across Plasma (Dolphin, KRunner, etc.).
    configFile.kdeglobals.General = {
      TerminalApplication = "kitty";
      TerminalService = "kitty.desktop";
    };

    # Rebind Ctrl+Alt+T from Konsole to Kitty.
    shortcuts = {
      "services/org.kde.konsole.desktop"."_launch" = [ ];
      "services/kitty.desktop"."_launch" = "Ctrl+Alt+T";
    };
  };
}
