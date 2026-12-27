# Lock screen, and what happens when you walk away.
{
  config,
  lib,
  pkgs,
  ...
}:

let
  palette = import ./palette.nix;
  hyprlock = lib.getExe config.programs.hyprlock.package;
  hyprctl = lib.getExe' pkgs.hyprland "hyprctl";
  loginctl = lib.getExe' pkgs.systemd "loginctl";
  pidof = lib.getExe' pkgs.procps "pidof";
  screen = action: "${hyprctl} dispatch 'hl.dsp.dpms({ action = \"${action}\" })'";
in
{
  programs.hyprlock = {
    enable = true;
    settings = {
      general.hide_cursor = true;

      background = [
        {
          monitor = "";
          path = "screenshot";
          color = "rgb(${palette.base})";
          blur_passes = 3;
          blur_size = 8;
          brightness = 0.6;
        }
      ];

      label = [
        {
          monitor = "";
          text = "$TIME";
          color = "rgb(${palette.text})";
          font_family = "Inter";
          font_size = 90;
          position = "0, 140";
          halign = "center";
          valign = "center";
        }
      ];

      input-field = [
        {
          monitor = "";
          size = "280, 50";
          position = "0, -40";
          halign = "center";
          valign = "center";
          outline_thickness = 2;
          outer_color = "rgb(${palette.accent})";
          inner_color = "rgb(${palette.base})";
          font_color = "rgb(${palette.text})";
          check_color = "rgb(${palette.yellow})";
          fail_color = "rgb(${palette.red})";
          placeholder_text = "Password";
        }
      ];
    };
  };

  services.hypridle = {
    enable = true;
    settings = {
      general = {
        lock_cmd = "${pidof} hyprlock || ${hyprlock}";
        before_sleep_cmd = "${loginctl} lock-session";
        after_sleep_cmd = screen "enable";
      };

      # Playing a video pauses both timers.
      listener = [
        {
          timeout = 600; # lock after 10 minutes
          on-timeout = "${loginctl} lock-session";
        }
        {
          timeout = 660; # screen off a minute later
          on-timeout = screen "disable";
          on-resume = screen "enable";
        }
      ];
    };
  };
}
