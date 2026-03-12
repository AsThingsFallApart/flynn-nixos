/**
 * {
 *   name = "nixos-configurations/cross-host/mullvad.nix";
 *   purpose = "define options to use a Virtual Private Network (VPN), currently Mullvad";
 *   inspiredBy = [ "https://nixos.wiki/wiki/Mullvad_VPN" ];
 * };
 */

{ pkgs, ... }: {
  services.mullvad-vpn = {
    enable = true;
    package = pkgs.mullvad-vpn;
  };
}
