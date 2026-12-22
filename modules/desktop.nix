{ pkgs, ... }:

{
  # Enable the X11 windowing system.
  services.xserver = {
    enable = true;
    autoRepeatDelay = 200;
    autoRepeatInterval = 35;
    windowManager.qtile.enable = true;

    # Use the highest refresh rate available at each monitor's current resolution.
    displayManager.sessionCommands = ''
      ${pkgs.xrandr}/bin/xrandr | ${pkgs.gawk}/bin/awk '
        /^[^ ]/ { out = ($2 == "connected") ? $1 : "" }
        out && /\*/ {
          max = 0
          for (i = 2; i <= NF; i++) if ($i + 0 > max + 0) max = $i
          sub(/[*+]+$/, "", max)
          print out, $1, max
        }
      ' | while read -r out mode rate; do
        ${pkgs.xrandr}/bin/xrandr --output "$out" --mode "$mode" --rate "$rate"
      done
    '';
  };

  services.displayManager.ly.enable = true;

  # Enable sound.
  # services.pulseaudio.enable = true;

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  programs.firefox.enable = true;

  environment.systemPackages = with pkgs; [
    alacritty
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];
}
