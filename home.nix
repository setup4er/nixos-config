{ config, pkgs, inputs, userName, ... }:

{
	home.username = userName;
	home.homeDirectory = "/home/${userName}";
	home.stateVersion = "26.05";

	programs.neovim = {
		enable = true;
		defaultEditor = true;
		viAlias = true;
		vimAlias = true;

		extraPackages = with pkgs; [
			gcc
			git
			ripgrep
			fd
			tree-sitter
		];
	};
	xdg.configFile."nvim" = {
		source = ./nvim;
		recursive = true;
	};

	programs.home-manager.enable = true;
}
    
    
    
    
