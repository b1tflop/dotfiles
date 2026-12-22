{ ... }:

{
  # The driver's userspace libraries are proprietary.
  nixpkgs.config.allowUnfree = true;

  hardware.graphics.enable = true;

  # Enables the NVIDIA driver for both X11 and Wayland.
  services.xserver.videoDrivers = [ "nvidia" ];

  # Open kernel modules: recommended for GTX 16xx, RTX and newer.
  hardware.nvidia.open = true;
}
