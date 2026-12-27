{ ... }:

{
  hardware.graphics.enable = true;

  # Enables the NVIDIA driver for both X11 and Wayland.
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    # Required for Wayland compositors.
    modesetting.enable = true;

    # Preserve VRAM across suspend/resume on Wayland.
    powerManagement.enable = true;

    # Open kernel modules: recommended for GTX 16xx, RTX and newer.
    open = true;
  };
}
