{ config, lib, pkgs, hostName, userName, ... }:

{

  # Use the systemd-boot EFI boot loader.
  boot.loader = {
    systemd-boot.enable = false;
    timeout = null;
    efi.canTouchEfiVariables = true;

    grub = {
  	    enable = true;
	    device = "nodev";
	    efiSupport = true;
	    useOSProber = true;
	    configurationLimit = 2;
        
        extraEntries = ''
        menuentry "Windows" {
            insmod part_gpt
            insmod fat
            insmod search_fs_file
            insmod chain
           search --no-floppy --file --set=root /EFI/Microsoft/Boot/bootmgfw.efi
         chainloader /EFI/Microsoft/Boot/bootmgfw.efi
        }
        '';

    };
  };

  networking.hostName = hostName; # Define your hostname.

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;
  networking.nameservers = ["77.88.8.8" "1.1.1.1"];
  networking.networkmanager.dns = "none";

    # Network TTL
    boot.kernel.sysctl = {
    "net.ipv4.ip_default_ttl" = 65;
  };

    # Bluetooth settings
    hardware.bluetooth = {
        enable = true;
        powerOnBoot = false;
    };
    services.blueman.enable = true;

    # Cooler processor
    services.thermald.enable = true;

    # Power mode
    services.power-profiles-daemon.enable = true;
    
    # Safe auto-poweroff when battery is low
    services.upower = {
        enable = true;
        percentageLow = 20;
        percentageCritical = 5;
        percentageAction = 3;
        criticalPowerAction = "PowerOff";
    };

  # Set your time zone.
  time.timeZone = "Europe/Minsk";

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Select internationalisation properties.
  # i18n.defaultLocale = "en_US.UTF-8";
  # console = {
  #   font = "Lat2-Terminus16";
  #   keyMap = "us";
  #   useXkbConfig = true; # use xkb.options in tty.
  # };

  # Enable the X11 windowing system.
  # services.xserver.enable = true;  

  # Configure keymap in X11
  # services.xserver.xkb.layout = "us";
  # services.xserver.xkb.options = "eurosign:e,caps:escape";

  # Enable CUPS to print documents.
  # services.printing.enable = true;

  # Enable sound.
  # services.pulseaudio.enable = true;
  # OR
   services.pipewire = {
     enable = true;
     pulse.enable = true;
   };

    # Enable sound for power-plug/power-unplug
    services.udev.extraRules = ''
        SUBSYSTEM=="power_supply", ATTR{type}=="Mains", ATTR{online}=="1", RUN+="${pkgs.su}/bin/su ${userName} -c 'XDG_RUNTIME_DIR=/run/user/1000 ${pkgs.pipewire}/bin/pw-play /etc/profiles/per-user/${userName}/share/sounds/ocean/stereo/power-plug.oga'"
        SUBSYSTEM=="power_supply", ATTR{type}=="Mains", ATTR{online}=="0", RUN+="${pkgs.su}/bin/su ${userName} -c 'XDG_RUNTIME_DIR=/run/user/1000 ${pkgs.pipewire}/bin/pw-play /etc/profiles/per-user/${userName}/share/sounds/ocean/stereo/power-unplug.oga'"
      '';

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  users.users.${userName} = {
     isNormalUser = true;
     extraGroups = [ "wheel" "networkmanager" "dialout" "plugdev"]; # Enable ‘sudo’ for the user.
   };

    # Entry screen
    services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --cmd start-hyprland";
        user = "greeter";
      };
    };
  };

  # Rules for users
  systemd.tmpfiles.rules = [
    "d /etc/nixos 0755 ${userName} users -"
    "Z /etc/nixos - ${userName} users -"
  ];

    # Enable download and install uncommmercial apps
    nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
    environment.systemPackages = with pkgs; [
        vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
        wget
	    htop
	    git
	    nodejs_22
        gcc
        tree
        docker
        swayosd
    ];
    # Fonts packages. Here you can install font package.
    fonts.packages = with pkgs; [
        nerd-fonts.jetbrains-mono
    ];
    
    # Flakes setup
    nix.settings.experimental-features = [ "nix-command" "flakes" ];

      services.udev.packages = with pkgs; [
        # Microcontrollers
        openocd
        stlink

        # Waybar
        swayosd
      ];

      programs.nix-ld = {
        enable = true;
        libraries = with pkgs; [
          stdenv.cc.cc.lib
          zlib
          libusb1
          udev
        ];
      };

      environment.localBinInPath = true;


    # Graphical shell 
    programs.hyprland.enable = true;
    # Default redactor system variable
    environment.variables.EDITOR = "nvim";
    environment.variables.VISUAL = "nvim";

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };i
  programs.starship = {
  enable = true;
  settings = {
    add_newline = false;
    format = "$username@$hostname:$directory$git_branch$nix_shell\\$ ";
    username = {
      show_always = true;
      format = "[$user](bold green)";
    };
    hostname = {
      ssh_only = false;
      format = "[$hostname](bold green)";
    };

    git_branch = {
      symbol = "";
      format = "[\\($branch\\)](bold yellow)";
    };
    nix_shell = {
      symbol = "";
      format = "[\\(nix\\)](bold blue) ";
    };
    };
  };

programs.bash.interactiveShellInit = ''
  shopt -u huponexit

  run() {
    if [ $# -eq 0 ]; then
      echo "Использование: run <программа> [аргументы]"
      return 1
    fi

    if ! command -v "$1" >/dev/null 2>&1; then
        echo "Программа не найдена: $1"
        return 127
        fi

        setsid -f "$@" >/dev/null 2>&1 < /dev/null
    }

  # Автодополнение программ и их аргументов по Tab (работает как у sudo)
    if declare -F _command >/dev/null; then
        complete -F _command run
    else
        complete -c run
    fi
'';

  programs.bash.shellAliases = {

    # Build/Rebuild/Update Aliases (System Aliases)
	rebuild = ''sudo nixos-rebuild switch --flake path:/etc/nixos#nixos'';
	build = ''sudo nixos-rebuild build --flake path:/etc/nixos#nixos'';
	update = ''sudo nix flake update /etc/nixos && sudo nixos-rebuild switch --flake path:/etc/nixos#nixos'';
    clean = ''sudo nix-collect-garbage'';
	rollback = "sudo nixos-rebuild switch --rollback";
    
    # Console Aliases
	la = "ls -a";
	cls = "clear";
    
    # Nvim Aliases
	conf = "nvim /etc/nixos/configuration.nix";
	flake = "nvim /etc/nixos/flake.nix";
	home = "nvim /etc/nixos/home.nix";
    hypr = "nvim /etc/nixos/configs/hypr/hyprland.lua";
    
    # Directory Aliases
    nixd = "cd /etc/nixos";
    
    # Waybar Aliases
    waybar_reload = "pkill -SIGUSR2 waybar || (pkill waybar; waybar 2>/dev/null)";
    waybarconf = "nvim /etc/nixos/configs/waybar/config.jsonc";
    waybarstyle = "nvim /etc/nixos/configs/waybar/style.css";
};
  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.

  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.05"; # Did you read the comment?

}

