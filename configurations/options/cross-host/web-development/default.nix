/**
 * {
 *   name = "nixos-configurations/cross-host/web-development/default.nix";
 *   purpose = "import modules important for developing web applications";
 * };
 */

{ ... }: {
  imports = [
    ./node.nix
    ./prettierd.nix
  ];
}
