/**
 * {
 *   name = "nixos-configurations/cross-host/vpn/default.nix";
 *   purpose = "import modules that compose a working Virtual Private Network (VPN)";
 * };
 */

{ ... }: {
  imports = [
    ./mullvad.nix
    ./systemd-resolved.nix
  ];
}
