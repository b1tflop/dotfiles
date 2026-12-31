# Terminal emulator.
{ ... }:

let
  palette = import ./palette.nix;
  hex = colour: "#${colour}";
in
{
  programs.kitty = {
    enable = true;

    font = {
      name = "JetBrainsMono Nerd Font";
      size = 11;
    };

    shellIntegration.enableBashIntegration = true;

    settings = {
      # Wayland and transparency (KWin blurs transparent Kitty windows natively).
      linux_display_server = "wayland";
      background_opacity = "0.80";
      background_blur = 1;
      dynamic_background_opacity = true;

      # Window and ergonomics.
      window_padding_width = 12;
      confirm_os_window_close = 0;
      enable_audio_bell = false;
      scrollback_lines = 10000;
      cursor_shape = "beam";
      url_style = "curly";

      # Tab bar (hidden when only one tab is open).
      tab_bar_edge = "top";
      tab_bar_style = "powerline";
      tab_powerline_style = "slanted";
      tab_bar_min_tabs = 2;

      # Catppuccin Mocha palette.
      foreground = hex palette.text;
      background = hex palette.base;
      selection_foreground = hex palette.base;
      selection_background = hex palette.accent;
      cursor = hex palette.accent;
      cursor_text_color = hex palette.base;
      url_color = hex palette.blue;

      active_border_color = hex palette.accent;
      inactive_border_color = hex palette.surface1;

      active_tab_foreground = hex palette.crust;
      active_tab_background = hex palette.accent;
      inactive_tab_foreground = hex palette.text;
      inactive_tab_background = hex palette.surface0;
      tab_bar_background = hex palette.crust;

      # Normal ANSI colours.
      color0 = hex palette.surface1;
      color1 = hex palette.red;
      color2 = hex palette.green;
      color3 = hex palette.yellow;
      color4 = hex palette.blue;
      color5 = hex palette.pink;
      color6 = hex palette.teal;
      color7 = hex palette.subtext;

      # Bright ANSI colours.
      color8 = hex palette.overlay0;
      color9 = hex palette.red;
      color10 = hex palette.green;
      color11 = hex palette.yellow;
      color12 = hex palette.blue;
      color13 = hex palette.pink;
      color14 = hex palette.teal;
      color15 = hex palette.text;
    };
  };

  home.sessionVariables.TERMINAL = "kitty";
  xdg.configFile."xdg-terminals.list".text = "kitty.desktop\n";
}
