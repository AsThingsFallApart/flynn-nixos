/**
 * {
 *  name = "/etc/nixos/configurations/cross-host/crack/aisleriot.nix";
 *  purpose = "enable package 'aisleriot' to play Klondike Solitaire";
 * };
 */

{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    aisleriot
  ];
}

