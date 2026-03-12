/**
 * {
 * 	name = "/etc/nixos/configurations/agents/flores.nix";
 * 	purpose = "define home-manager options for agent 'flores'";
 * };
 */

{ ... }: {
	imports = [
		../options/home-manager/flores
	];

	home = {
		stateVersion = "25.05";
		username = "flores";
		homeDirectory = "/home/flores";
	};
}
