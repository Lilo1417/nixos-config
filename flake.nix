{
  description = "My NixOS config";

  inputs = {
    nixpks.url = "github:NixOS/nixpkgs/nixos-25.05";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... }: {
    nixosConfigurations = {
      desktop = nixpkgs.lib.nixosSystem {
	system = "x86_64-linux";
	modules = [
	./hosts/desktop/configuration.nix
	home-manager.nixosModules.home-manager {
	    home-manager.useGlobalPkgs = true;
	    home-manager.useUserPackages = true;
	    home-manager.users.lilo = import ./home/lilo.nix;
	  }
	];
      };
    };
  };
}
