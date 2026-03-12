/**
 * {
 *   name = "nixos-configurations/cross-host/tor.nix";
 *   purpose = "enable and configure tor and tor browser"
 *   inspiredBy = [ "https://wiki.nixos.org/wiki/Tor" ];
 * };
 */

{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    tor-browser
  ];

  services.tor = {
    enable = true;
    openFirewall = true;
  };
}
