/**
 * {
 *   name = "nixos-configurations/cross-host/crack/steam.nix";
 *   purpose = "enable Steam, a video game digital distribution service from Valve";
 *   inspiredBy = [ "https://nixos.wiki/wiki/Steam" ];
 * };
 */

{ pkgs, ... }: {
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
    dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
    localNetworkGameTransfers.openFirewall = true; # Open ports in the firewall for Steam Local Network Game Transfers
  };

	nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (pkgs.lib.getName pkg) [
		"steam"
		"steam-original"
		"steam-unwrapped"
		"steam-run"
	];
}
