/**
 * {
 *   name = "home-manager/gnome/default.nix";
 *   purpose = "configure the GNOME desktop manager by importing and setting options";
 * };
 */

{ ... }: {
  imports = [
    ./extensions
    ./dconf.nix
  ];
}
