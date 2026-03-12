/**
 * {
 *   name = "nixos-configurations/cross-host/ios/ifuse.nix";
 *   purpose = "enable package 'ifuse' system-wide";
 *   inspiredBy = [ "https://nixos.wiki/wiki/IOS" ];
 * };
 */

{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    ifuse
  ];
}
