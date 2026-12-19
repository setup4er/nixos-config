{ config, pkgs, lib, inputs, userName, ... }:

{
	home.username = userName;
	home.homeDirectory = "/home/${userName}";
	home.stateVersion = "26.05";

    # Install programs here
    home.packages = with pkgs; [
        # Apps
        telegram-desktop
        discord
        google-chrome

        # Clipboard
        grim
        slurp
        wl-clipboard
        
        # Waybar
        waybar

        # Terminal
        kitty

        # NEOVIM
        neovim
        repgrep
        fd
        tree-sitter
   ];

    # Symlinks needs for connect configs to system
	home.activation.linkDotfiles = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
	mkdir -p "${config.home.homeDirectory}/.config"
	ln -sfn /etc/nixos/configs/nvim "${config.home.homeDirectory}/.config/nvim"
	ln -sfn /etc/nixos/configs/hypr "${config.home.homeDirectory}/.config/hypr"
        ln -sfn /etc/nixos/configs/kitty "${config.home.homeDirectory}/.config/kitty"
    '';


	programs.home-manager.enable = true;
}
    
    
    
    
