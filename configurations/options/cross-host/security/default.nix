/**
 * {
 *   name = "nixos-configurations/cross-host/security/default.nix";
 *   purpose = "import modules relevant to obfuscating operations";
 * };
 */

{ ... }: {
  imports = [
    ./vpn
    ./tor.nix
    ./gnome-keyring.nix
    ./seahorse.nix
    ./pdftk.nix
  ];
}
