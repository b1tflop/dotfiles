{ lib, pkgs, ... }:

let
  palette = import ./palette.nix;

  # Select an area, then save it, copy it and show a notification.
  screenshot = pkgs.writeShellApplication {
    name = "screenshot";
    runtimeInputs = with pkgs; [
      coreutils
      grim
      slurp
      wl-clipboard
      libnotify
    ];
    text = ''
      dir="$HOME/Pictures/Screenshots"
      file="$dir/$(date +%Y-%m-%d_%H-%M-%S).png"
      mkdir -p "$dir"

      if [ "''${1:-area}" = "screen" ]; then
        grim "$file"
      else
        area=$(slurp -d) || exit 0 # Escape cancels
        grim -g "$area" "$file"
      fi

      wl-copy --type image/png < "$file"
      notify-send --icon "$file" "Screenshot copied" "$file"
    '';
  };

  screenshot-annotate = pkgs.writeShellApplication {
    name = "screenshot-annotate";
    runtimeInputs = with pkgs; [
      coreutils
      grimblast
      satty
      wl-clipboard
    ];
    text = ''
      dir="$HOME/Pictures/Screenshots"
      mkdir -p "$dir"
      grimblast --freeze save area - \
        | satty -f - --copy-command wl-copy -o "$dir/%Y%m%d_%H%M%S.png"
    '';
  };

  power-menu = pkgs.writeShellApplication {
    name = "power-menu";
    runtimeInputs = with pkgs; [
      coreutils
      fuzzel
      hyprland
      systemd
    ];
    text = ''
      choice=$(printf '%s\n' Lock "Log out" Suspend Restart "Shut down" \
        | fuzzel --dmenu --lines 5 --width 20 --prompt "") || exit 0

      case "$choice" in
        Lock) loginctl lock-session ;;
        "Log out") hyprctl dispatch 'hl.dsp.exit()' ;;
        Suspend) systemctl suspend ;;
        Restart) systemctl reboot ;;
        "Shut down") systemctl poweroff ;;
      esac
    '';
  };

  clipboard-menu = pkgs.writeShellApplication {
    name = "clipboard-menu";
    runtimeInputs = with pkgs; [
      cliphist
      fuzzel
      wl-clipboard
    ];
    text = ''
      entry=$(cliphist list | fuzzel --dmenu --width 60 --prompt "") || exit 0
      printf '%s' "$entry" | cliphist decode | wl-copy
    '';
  };
in
{
  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";

    # Use the packages installed by modules/desktop.nix.
    package = null;
    portalPackage = null;

    extraLuaFiles = {
      # The colours, available in Lua as require("palette").
      palette = {
        autoLoad = false;
        content = "return ${lib.generators.toLua { } palette}\n";
      };
      settings = ./hyprland.lua;
    };
  };

  services.hyprpaper = {
    enable = true;
    settings = {
      splash = false;
      wallpaper = [
        {
          monitor = ""; # all monitors
          path = "${./wallpapers/wallpaper.png}";
        }
      ];
    };
  };

  services.hyprpolkitagent.enable = true; # password prompts for graphical apps
  services.cliphist.enable = true; # clipboard history

  home.packages = [
    screenshot
    screenshot-annotate
    power-menu
    clipboard-menu
    pkgs.grimblast
    pkgs.satty
    pkgs.wl-clipboard
    pkgs.playerctl
  ];
}
