/**
 * {
 * 	name = "/etc/nixos/configurations/agents/loser.nix"; 
 * 	purpose = "define home-manager options for agent 'loser'";
 * };
 */

{ ... }: {
	imports = [
		../options/home-manager/loser
	];

	home = {
		stateVersion = "24.05";
		username = "loser";
		homeDirectory = "/home/loser";
	};
}
