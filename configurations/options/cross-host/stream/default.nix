/*
 * {
 *  name = "/etc/nixos/configurations/options/cross-host/stream/default.nix";
 *  purpose = "list all streaming packages";
 * };
 */

{ ... }: {
  imports = [
    ./obs.nix
  ];
}
