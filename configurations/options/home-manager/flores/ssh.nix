
/**
 * {
 *   name = "/etc/nixos/configurations/options/home-manager/flores/ssh.nix";
 *   purpose = "declare ssh config for agent 'flores'";
 * };
 */

{ ... }: {
	programs.ssh = {
		enable = true;
		enableDefaultConfig = false;
		# e.g. git clone git@{host}:{owner}/{repo}
		matchBlocks = {
			# {host} = {
				# hostname = "github.com";
				# user = "atfa";
				# identityFile = "~/.ssh/atfa";
			# };
			"github.com" = {
				hostname = "github.com";
				user = "atfa";
				identityFile = "~/.ssh/atfa";
			};
			"flores" = {
				hostname = "github.com";
				user = "loser_mcmonster";
				identityFile = "~/.ssh/id_ed25519";
			};
		};
	};
}
