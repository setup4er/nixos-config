{
	inputs = {
        	nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
            
            #Minecraft
            freesm.url = "github:FreesmTeam/FreesmLauncher";
            freesm.inputs.nixpkgs.follows = "nixpkgs";
        home-manager = {
			url = "github:nix-community/home-manager/release-26.05";
			inputs.nixpkgs.follows = "nixpkgs";
		};
        quickshell-overview = {
            url = "github:Shanu-Kumawat/quickshell-overview";
            flake = false;
        };
    };

	outputs = { self, nixpkgs, home-manager, ... }@inputs: 
		
                    # Dont forget set paswword with passwd
		let
			userName = "ivan-thecat"; 	# Write your userName
			hostName = "nixos";		# Write your hostName
		in
	{
                nixosConfigurations.nixos = nixpkgs.lib.nixosSystem 
		{
                system = "x86_64-linux";
                specialArgs = { inherit hostName userName; };
                modules = 
		[
			./configuration.nix
			./hardware-configuration.nix
                	home-manager.nixosModules.default
			{
				home-manager = 
				{
					useGlobalPkgs = true;
					useUserPackages = true;
					extraSpecialArgs = { inherit inputs userName; };
					users.${userName} = ./home.nix;
				};
			}
		];
                };
         };
}
