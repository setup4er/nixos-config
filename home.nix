{ config, pkgs, lib, inputs, userName, ... }:

{
	home.username = userName;
	home.homeDirectory = "/home/${userName}";
	home.stateVersion = "26.05";

    home.packages = with pkgs; [
        telegram-desktop
        discord
        google-chrome

        # Terminal
        kitty

        # NEOVIM
        neovim
        repgrep
        fd
        tree-sitter
   ];

	home.activation.linkDotfiles = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
	mkdir -p "${config.home.homeDirectory}/.config"
	ln -sfn /etc/nixos/configs/nvim "${config.home.homeDirectory}/.config/nvim"
	ln -sfn /etc/nixos/configs/hypr "${config.home.homeDirectory}/.config/hypr"
        ln -sfn /etc/nixos/configs/kitty "${config.home.homeDirectory}/.config/kitty"
    '';


	programs.home-manager.enable = true;
}
    
    
    
    
