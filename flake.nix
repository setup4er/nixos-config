{
    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    };

    outputs = { self, nixpkgs, ... }@inputs: {
                nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
                system = "x86_64-linux";
                specialArgs = { 
                    hostName = "nixos";
                    userName = "ivan-thecat";
                    };
                modules = [
                    ./configuration.nix
                    /etc/nixos/hardware-configuration.nix
                ];
                };
            };
}
