/**
 * {
 *   name = "nixos-configurations/cross-host/crack/vesktop.nix";
 *   purpose = "enable package 'vesktop' for discord-linux compatibility";
 * };
 */

{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    vesktop
  ];
}
