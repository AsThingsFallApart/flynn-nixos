/**
 * {
 *   name = "nixos-configurations/cross-host/databases/default.nix";
 *   purpose = "import modules helpful in creating databases";
 * };
 */

{ ... }: {
  imports = [
    ./postgres.nix
  ];
}
