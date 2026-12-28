{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../configuration.nix
    ../../modules/desktop.nix
    ../../modules/nvidia.nix
  ];

  # Use the systemd-boot EFI boot loader.
  boot.loader = {
    systemd-boot = {
      enable = true;
      configurationLimit = 10;
      editor = false;
    };
    efi.canTouchEfiVariables = true;
  };

  networking.hostName = "nixos";

  # Machine-specific display layout; kept here rather than in the shared
  # home/hyprland.lua or the auto-generated hardware-configuration.nix.
  home-manager.users.daniel.wayland.windowManager.hyprland.extraLuaFiles.monitors = ./monitors.lua;

  # The release this machine was first installed with. Don't change it on upgrades.
  system.stateVersion = "26.11";
}
