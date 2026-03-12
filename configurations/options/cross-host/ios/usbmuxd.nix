/**
 * {
 *   name = "nixos-configurations/cross-host/ios/usbmuxd.nix";
 *   purpose = "enable daemon 'usbmuxd' for connection between iPhone and Linux";
 *   inspiredBy = [ "https://nixos.wiki/wiki/IOS" ];
 * };
 */

{ ... }: {
  services.usbmuxd.enable = true;
}
