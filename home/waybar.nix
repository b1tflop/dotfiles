{ lib, pkgs, ... }:

let
  palette = import ./palette.nix;
in
{
  programs.waybar = {
    enable = true;
    systemd.enable = true;

    settings.main = {
      layer = "top";
      position = "top";
      height = 34;
      spacing = 4;

      modules-left = [ "hyprland/workspaces" ];
      modules-center = [ "clock" ];
      modules-right = [
        "tray"
        "pulseaudio"
        "network"
      ];

      clock = {
        format = "{:%a %d %b  %H:%M}";
        tooltip-format = "<tt>{calendar}</tt>";
      };

      tray.spacing = 10;

      # Scroll to change the volume, click for the mixer.
      pulseaudio = {
        format = "{icon}  {volume}%";
        format-muted = "  muted";
        format-icons.default = [
          ""
          ""
        ];
        on-click = lib.getExe pkgs.pwvucontrol;
      };

      # Click for network settings.
      network = {
        format-wifi = "  {essid}";
        format-ethernet = "󰈀";
        format-disconnected = "󰪍  offline";
        tooltip-format = "{ifname}: {ipaddr}";
        on-click = "${lib.getExe pkgs.alacritty} --class nmtui -e ${lib.getExe' pkgs.networkmanager "nmtui"}";
      };
    };

    style = ''
      * {
        font-family: "Inter", "JetBrainsMono Nerd Font";
        font-size: 14px;
        min-height: 0;
      }

      window#waybar {
        background: alpha(#${palette.crust}, 0.75);
        color: #${palette.text};
      }

      #workspaces {
        margin-left: 6px;
      }

      #workspaces button {
        margin: 4px 2px;
        padding: 0 8px;
        border: none;
        border-radius: 8px;
        background: transparent;
        color: #${palette.overlay0};
      }

      #workspaces button:hover {
        background: #${palette.surface0};
        box-shadow: none;
        text-shadow: none;
      }

      #workspaces button.active {
        background: #${palette.accent};
        color: #${palette.crust};
      }

      #workspaces button.urgent {
        background: #${palette.red};
        color: #${palette.crust};
      }

      #clock {
        font-weight: 600;
      }

      #tray,
      #pulseaudio,
      #network {
        padding: 0 10px;
      }

      #network {
        margin-right: 6px;
      }

      #pulseaudio.muted,
      #network.disconnected {
        color: #${palette.overlay0};
      }

      tooltip {
        background: #${palette.base};
        border: 1px solid #${palette.surface1};
        border-radius: 8px;
      }

      tooltip label {
        color: #${palette.text};
      }
    '';
  };
}
