# Terminal, launcher and notifications.
{ ... }:

let
  palette = import ./palette.nix;
  hex = colour: "#${colour}";
in
{
  programs.alacritty = {
    enable = true;
    settings = {
      window = {
        padding = {
          x = 12;
          y = 12;
        };
        dynamic_padding = true;
        opacity = 0.95;
      };
      font = {
        normal.family = "JetBrainsMono Nerd Font";
        size = 11;
      };
      cursor.style.shape = "Beam";
      colors = {
        primary = {
          background = hex palette.base;
          foreground = hex palette.text;
        };
        normal = {
          black = hex palette.surface1;
          red = hex palette.red;
          green = hex palette.green;
          yellow = hex palette.yellow;
          blue = hex palette.blue;
          magenta = hex palette.pink;
          cyan = hex palette.teal;
          white = hex palette.subtext;
        };
        bright = {
          black = hex palette.overlay0;
          red = hex palette.red;
          green = hex palette.green;
          yellow = hex palette.yellow;
          blue = hex palette.blue;
          magenta = hex palette.pink;
          cyan = hex palette.teal;
          white = hex palette.text;
        };
      };
    };
  };

  programs.fuzzel = {
    enable = true;
    settings = {
      main = {
        font = "Inter:size=13";
        icon-theme = "Papirus-Dark";
        prompt = "\"\"";
        width = 36;
        lines = 8;
        line-height = 26;
        horizontal-pad = 20;
        vertical-pad = 16;
        inner-pad = 8;
      };
      colors = {
        background = "${palette.base}e6";
        text = "${palette.text}ff";
        input = "${palette.text}ff";
        match = "${palette.accent}ff";
        selection = "${palette.surface0}ff";
        selection-text = "${palette.text}ff";
        selection-match = "${palette.accent}ff";
        border = "${palette.accent}ff";
      };
      border = {
        width = 2;
        radius = 10;
      };
    };
  };

  services.mako = {
    enable = true;
    settings = {
      font = "Inter 11";
      width = 360;
      margin = "10";
      padding = "14";
      background-color = "${hex palette.base}e6";
      text-color = hex palette.text;
      border-color = hex palette.surface1;
      border-size = 2;
      border-radius = 10;
      default-timeout = 5000;
      "urgency=critical" = {
        border-color = hex palette.red;
        default-timeout = 0;
      };
    };
  };
}
