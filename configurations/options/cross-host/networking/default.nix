/*
 * {
 *  name = "/etc/nixos/configurations/options/cross-host/networking/default.nix";
 *  purpose = "enumerate networking packages to import";
 * };
 */

{ ... }: {
  imports = [
    ./opensll.nix
  ];
}
