# Shared by every machine. Machine-specific settings live in hosts/.
{ pkgs, ... }:

{
  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Dublin";

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.daniel = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
      tree
    ];
  };

  environment.systemPackages = with pkgs; [
    vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    git
    wget
  ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Temporary, until nixpkgs Zotero package is brought to date.
  nixpkgs.config.permittedInsecurePackages = [
  	"firefox-esr-140-bin-unwrapped-140.17.0esr"
  ];
}
