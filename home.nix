{ config, pkgs, inputs, userName, ... }:

{
	home.username = userName;
	home.homeDirectory = "/home/${userName}";
	home.stateVersion = "26.05";

        # Neovim configuration

	programs.neovim = {
		enable = true;
		defaultEditor = true;
		viAlias = true;
		vimAlias = true;

		extraPackages = with pkgs; [
			ripgrep
			fd
			tree-sitter
		];
	};
	
	xdg.configFile."nvim".source = ./nvim;
	xdg.configFile."hypr".source = ./hypr;

    # Kitty terminal configuration 
    programs.kitty = {
        enable = true;

        themeFile = "Catppuccin-Mocha";

        font= {
            name = "JetBrainsMono Nerd Font";
            size = 12;
        };

        settings = {
            confirm_os_window_close = 0;
            background_opacity = "0.9";
            enable_audio_bell = false;
            cursor_shape = "beam";
        };
        keybindings = {
            "ctrl+shift+c" = "copy_to_clipboard";
            "cltrl+shift+v" = "paste_from_clipboard"; 
        };
    };

	programs.home-manager.enable = true;
}
    
    
    
    
