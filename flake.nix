{
  description = "flakes-btw";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    quickshell = {
      url = "github:outfoxxed/quickshell";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia-shell";
      inputs.nixpkgs.follows = "nixpkgs";
#      inputs.quickshell.follows = "quickshell";
    };

    niri.url = "github:YaLTeR/niri";

  };

  outputs = inputs@{ self, nixpkgs, home-manager, ... }: {
    nixosConfigurations.i-use-nixos-btw = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [ 
	./configuration.nix

        home-manager.nixosModules.home-manager 
	{
	  home-manager = {
	    useGlobalPkgs = true;
	    useUserPackages = true;
	    users.lucius = import ./home.nix;
	    extraSpecialArgs = { inherit inputs; };
	    backupFileExtension = "backup";
	  };
	}
      ];
    };
  };
}
