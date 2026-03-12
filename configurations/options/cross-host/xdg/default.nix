/**
 * {
 *   name = "/etc/nixos/configurations/options/cross-host/xdg/default.nix";
 *   purpose = "import xdg options";
 * };
 */

{ ... }: {
  imports = [
    ./options.nix
  ];
}
