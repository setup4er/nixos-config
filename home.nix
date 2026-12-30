{ config, pkgs, lib, inputs, userName, ... }:

{
	home.username = userName;
	home.homeDirectory = "/home/${userName}";
	home.stateVersion = "26.05";

    # Install programs here
    home.packages = with pkgs; [
        # Apps
        telegram-desktop
        google-chrome
        lm_sensors
        inputs.freesm.packages.${pkgs.stdenv.hostPlatform.system}.freesmlauncher
        vscode
        vesktop

        # Languages & toolchains
        uv
        jdk21
        python3

        # Clipboard
        grim
        slurp
        wl-clipboard

        # Hyprland programs/utils
        waybar # Taskbar
        kitty # Terminal
        quickshell # Windows workspace
        socat

        # Notify utilities & Sounds
        libnotify # Use for show custom notifications (ex. warning charge)
        swaynotificationcenter
        kdePackages.ocean-sound-theme

        # Waybar utilities
        pavucontrol
        brightnessctl
        networkmanagerapplet
        blueman
        playerctl

        # File manager
        kdePackages.dolphin
        
        # Microcontrollers packages
        kicad
        openocd
        stlink
        esptool
        picocom
        platformio

        # NEOVIM
        neovim
        ripgrep
        pyright
        ruff
        fd
        tree-sitter
   ];
  
    # Cursor settings
    # For change cursor you can download and unarchive cursor in '/etc/nixos/assets/cursors/*' 
    # and change '/etc/nixos/assets/cursors/config.json
    home.pointerCursor =
      let
        cursorCfg = builtins.fromJSON (builtins.readFile ./assets/cursors/cursor.json);
        mkCursor = name: pkgs.runCommand name { } "mkdir -p $out/share/icons && cp -r ${./assets/cursors/${name}} $out/share/icons/${name}";
      in
      {
        gtk.enable = true;
        x11.enable = true;
        hyprcursor.enable = true;
        name = cursorCfg.name;
        size = cursorCfg.size;
        package = mkCursor cursorCfg.name;
      };
        
    gtk = {
        enable = true;
        theme = {
          name = "Adwaita-dark";
          package = pkgs.gnome-themes-extra;
        };
        gtk3.extraConfig = {
          gtk-application-prefer-dark-theme = 1;
        };
        gtk4.extraConfig = {
          gtk-application-prefer-dark-theme = 1;
        };
      };

    dconf.settings = {
        "org/gnome/desktop/interface" = {
          color-scheme = "prefer-dark";
        };
      };


    # Peripherial handling
    services.swayosd.enable = true;

    # Symlinks needs for connect configs to system
	home.activation.linkDotfiles = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
	mkdir -p "${config.home.homeDirectory}/.config"
    mkdir -p "${config.home.homeDirectory}/.local/share"
    mkdir -p "${config.home.homeDirectory}/.config/quickshell/overview"
    mkdir -p "${config.home.homeDirectory}/.local/share/hyprland/plugins"

        ln -sfn /etc/nixos/configs/nvim "${config.home.homeDirectory}/.config/nvim"

        ln -sfn /etc/nixos/configs/kitty "${config.home.homeDirectory}/.config/kitty"
       
        ln -sfn /etc/nixos/configs/hypr "${config.home.homeDirectory}/.config/hypr"
       
        ln -sfn "${inputs.quickshell-overview}" "${config.home.homeDirectory}/.local/share/quickshell-overview"
        ln -sfn /etc/nixos/configs/quickshell-overview "${config.home.homeDirectory}/.config/quickshell/overview"

        ln -sfn /etc/nixos/configs/waybar "${config.home.homeDirectory}/.config/waybar"

        ln -sfn /etc/nixos/configs/swaync "${config.home.homeDirectory}/.config/swaync"
        '';


	programs.home-manager.enable = true;
}
    
    
    
    
