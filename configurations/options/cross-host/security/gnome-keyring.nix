/**
 * {
 *   name = "nixos-configuratiions/cross-host/security/gnome-keyring.nix";
 *   purpose = "enable service 'gnome-keyring' to store confidential info";
 *   inspiredBy = [ "https://wiki.nixos.org/wiki/Secret_Service" ];
 * };
 */

{ ... }: {
  services.gnome.gnome-keyring.enable = true;
}
