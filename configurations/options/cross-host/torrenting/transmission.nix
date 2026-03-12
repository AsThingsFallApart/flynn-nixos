/**
 * {
 *   name = "nixos-configurations/cross-host/torrenting/transmission.nix";
 *   purpose = "enable transmission, a torrenting client";
 *   inspiredBy = [ "https://nixos.wiki/wiki/Transmission" ];
 * };
 */

{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    transmission_4
  ];
}
