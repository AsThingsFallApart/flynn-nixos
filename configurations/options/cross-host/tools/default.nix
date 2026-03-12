/**
 *  {
 *    name = "/etc/nixos/configurations/options/cross-host/tools/default.nix";
 *    purpose = "enable packages that enable functionality in other packages";
 *  };
 */

{ ... }: {
  imports = [
    ./nix-index.nix
    ./command-not-found.nix
  ];
}
