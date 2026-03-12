/**
 *	{
 *		name = "/etc/nixos/configurations/options/home-manager/flores/default.nix";
 *		purpose = "enumerate home-manager options for agent 'flores'";
 *	};
 */

{ ... }: {
	imports = [
		../cross-agent
		./ssh.nix
		./git.nix
	];
}
