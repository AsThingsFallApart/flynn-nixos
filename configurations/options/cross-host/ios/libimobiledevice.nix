/**
 * {
 *   name = "nixos-configurations/cross-host/ios/libimobiledevice.nix";
 *   purpose = "enable library 'libimobiledevice' which provides command 'idevicepair'";
 *   inspiredBy = [ "https://nixos.wiki/wiki/IOS" ];
 * };
 */

{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    libimobiledevice
  ];
}
