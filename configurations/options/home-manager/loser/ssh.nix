/**
 * {
 *   name = "/etc/nixos/configurations/options/home-manager/loser/ssh.nix";
 *   purpose = "declare ssh config for agent 'loser'";
 * };
 */

{ ... }: {
	programs.ssh = {
		enable = true;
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
			"loser_mcmonster" = {
				hostname = "github.com";
				user = "loser_mcmonster";
				identityFile = "~/.ssh/id_ed25519";
			};
		};
	};
}
