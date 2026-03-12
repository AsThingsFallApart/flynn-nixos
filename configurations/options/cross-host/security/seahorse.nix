/**
 * {
 *   name = "nixos-configurations/cross-host/security/seahorse.nix";
 *   purpose = "enable a Graphical User Interface for service 'gnome-keyring'";
 *   inspiredBy = [ "https://wiki.nixos.org/wiki/Secret_Service" ];
 * };
 */

{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    seahorse
  ];
}
