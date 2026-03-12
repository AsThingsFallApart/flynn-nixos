/**
 *  {
 *    name = "/etc/nixos/configurations/home-manager/default.nix";
 *    notes = ["home-manager is an implementation of the nix language that declaratively defines attributes at the 'per-person' level", "conversely, the file at path '/nixos-configurations/cross-host' defines attributes at the global level", "all NixOS hosts use the same home-manager config except for the options they override in "];
 */

{...}: {
  imports = [
	./nixvim
	./tmux.nix
	./gnome
	./music
  ];
}
