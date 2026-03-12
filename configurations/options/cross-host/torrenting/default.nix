/**
 * {
 *   name = "nixos-configurations/cross-host/torrenting/default.nix";
 *   purpose = "import modules for handling torrents";
 * };
 */

{ ... }: {
  imports = [
    ./transmission.nix
  ];
}
