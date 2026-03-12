/**
 * {
 *   name = "/etc/nixos/configurations/hosts/machine5/default.nix";
 *   purpose = "define options specific to NixOS host `machine5`";
 * };
 */

{ ... }: {
	imports = [
		../../options/cross-host
		./hardware-configuration.nix
	];

	networking.hostName = "machine5";

	# "why?": see: https://github.com/nix-darwin/nix-darwin/issues/423
	# the `users.users.<name>` option must match option `home-manager.users.<name>` value
	users.users.flores = {
		isNormalUser = true;
		name = "flores";
		home = "/home/flores";
		description = "flores";
		extraGroups = [ "networkmanager" "wheel" ];
	};

	# `machine5`'s CPU is a 'Intel Core Ultra 7 Processor 155H'
	# since the CPU is 14th generation, some options need to be set
	# to avoid NixOS defaulting to 'Software Rendering' graphics
	#	see: https://nixos.wiki/wiki/Intel_Graphics
	boot.kernelParams = [ "i915.force_probe=7d55" ];
}
