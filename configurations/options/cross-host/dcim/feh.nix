/**
 * {
 *   name = "nixos-configurations/cross-host/dcim/feh.nix";
 *   purpose = "enable feh, an image viewer";
 * };
 */

{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    feh
  ];
}
