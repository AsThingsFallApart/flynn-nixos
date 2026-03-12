/**
 * {
 *   name = "/etc/nixos/configurations/hosts/machine4";
 *   purpose = "define options specific to nixos host `machine4`";
 * };
 */
{ ... }: {
    imports = [
      ../../options/cross-host
      ./hardware-configuration.nix
    ];

	networking.hostName = "machine4";

	users.users.loser = {
		isNormalUser = true;
		name = "loser";
		home = "/home/loser";
		description = "loser";
		extraGroups = [ "networkmanager" "wheel" ];
	};
}
