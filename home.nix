{ config, pkgs, ... }:

{
	home.username = "daniel";
	home.homeDirectory = "/home/daniel";
	home.stateVersion = "26.11";
	programs.bash = {
		enable = true;
		shellAliases = {
			btw = "echo I use nixos, btw";
		};
	};

	programs.git = {
		enable = true;
		settings.user = {
			name = "Daniel Doherty";
			email = "21028098+drd00@users.noreply.github.com";
		};
	};

	home.packages = with pkgs; [
		neovim
		ripgrep
		gh
		nil
		nixpkgs-fmt
		nodejs
		gcc
		fastfetch
	];
}
