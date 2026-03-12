/**
 * {
 *  name = "/etc/nixos/nixos-configurations/cross-host/vlc.nix";
 *  purpose = "add vlc for playing videos";
 * };
 */

{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    vlc
  ];
}
