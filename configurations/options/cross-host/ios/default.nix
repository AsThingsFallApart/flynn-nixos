/**
 * {
 *   name = "nixos-configurations/cross-host/ios/default.nix";
 *   purpose = "import packages for IOS-Linux compatibility";
 *   inspiredBy = [ "https://nixos.wiki/wiki/IOS" ];
 * };
 */

{ ... }: {
  imports = [
    ./ifuse.nix
    ./usbmuxd.nix
    ./libimobiledevice.nix
  ];
}
