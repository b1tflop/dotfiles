{ pkgs, ... }:

{
  # Hyprland itself. It's configured per user in home/hyprland.nix.
  programs.hyprland.enable = true;
  services.displayManager.ly.enable = true;

  # Let hyprlock check your password. Without this you can't unlock the screen.
  security.pam.services.hyprlock = { };

  # Ask Electron and Chromium apps to run natively on Wayland.
  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  # Sound, and screen sharing.
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  programs.firefox.enable = true;

  fonts.packages = with pkgs; [
    inter
    nerd-fonts.jetbrains-mono
    noto-fonts
    noto-fonts-color-emoji
  ];
}
