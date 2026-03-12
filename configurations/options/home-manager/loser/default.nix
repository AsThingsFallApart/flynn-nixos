/**
 *	{
 *		name = "/etc/nixos/configurations/options/home-manager/loser/default.nix";
 *		purpose = "enumerate home-manager options for agent 'loser'";
 *	};
 */

{ ... }: {
	imports = [
		../cross-agent
        ./git.nix
        ./ssh.nix
	];
}
