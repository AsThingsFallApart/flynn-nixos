/**
 * {
 *   name = "nixos-configurations/machine3/default.nix";
 *   purpose = "define options specific for nixos host `machine3`";
 * };
 */
{ ... }: {
  imports = [
    ../../options/cross-host
    ./hardware-configuration.nix
  ];

  networking.hostName = "machine3";
}
