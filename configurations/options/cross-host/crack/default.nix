/**
 * {
 *   name = "nixos-configurations/cross-host/crack/default.nix";
 *   purpose = "import addicting modules";
 * };
 */

{ ... }: {
  imports = [
    ./discord.nix
    ./steam.nix
    ./aisleriot.nix
    ./vesktop.nix
  ];
}
