/**
 * {
 *   name = "nixos-configurations/cross-host/dcim/default.nix";
 *   purpose = "import modules helpful in parsing and displaying digital camera images";
 * };
 */

{ ... }: {
  imports = [
    ./feh.nix
  ];
}
