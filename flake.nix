/**
 * {
 *   name = "flake.nix";
 *   purpose = "provide entry into entire nix configuration; enumerate inputs, enumerate outputs";
 *   notes = [
 *     "run command 'sudo git add .' before running command 'sudo nixos-rebuild switch' because all files referenced inside a flake must be staged to git. see: 'https://www.reddit.com/r/NixOS/comments/15cziyv/help_with_importing_local_files/'"
 *   ];
 * };
 */

{
  description = "NixOS multi-agent, multi-host configuration";

  inputs = {
    nixpkgs = {
      url = "github:nixos/nixpkgs/nixos-unstable";
    };

    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
    };

    ghostty = {
      url = "github:ghostty-org/ghostty";
    };
  };


  # argument `self` is used invisibly by the compiler
  outputs = {self, nixpkgs, home-manager, nixvim, ghostty }: {
    nixosConfigurations = {
      machine3 = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
	  ./configurations/hosts/machine3
	  nixvim.nixosModules.nixvim
	  home-manager.nixosModules.home-manager
	  {
	    home-manager.useGlobalPkgs = true;
	    home-manager.useUserPackages = true;
	    home-manager.sharedModules = [
	      # see: https://discourse.nixos.org/t/installing-and-configuring-nixvim-entirely-from-home-manager/41116/18
	      nixvim.homeModules.nixvim
	    ];
	    home-manager.users.loser = import ./configurations/agents/loser.nix;
	    environment.systemPackages = [
	      ghostty.packages.x86_64-linux.default
	    ];
	  }
        ];
      };
      machine4 = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
	  ./configurations/hosts/machine4
	  nixvim.nixosModules.nixvim
	  home-manager.nixosModules.home-manager
	  {
	    home-manager.useGlobalPkgs = true;
	    home-manager.useUserPackages = true;
	    home-manager.sharedModules = [
	      nixvim.homeModules.nixvim
	    ];
	    home-manager.users.loser = import ./configurations/agents/loser.nix;
	    environment.systemPackages = [
	      ghostty.packages.x86_64-linux.default
	    ];
	  }
        ];
      };
      machine5 = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
	  ./configurations/hosts/machine5
	  home-manager.nixosModules.home-manager
	  {
	    home-manager.useGlobalPkgs = true;
	    home-manager.useUserPackages = true;
	    home-manager.sharedModules = [
	      nixvim.homeModules.nixvim
	    ];
	    home-manager.users.flores = import ./configurations/agents/flores.nix;
	    environment.systemPackages = [
	      ghostty.packages.x86_64-linux.default
	    ];
	  }
        ];
      };
    };
  };
}
