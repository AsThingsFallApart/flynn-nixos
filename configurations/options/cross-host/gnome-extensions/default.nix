 /**
 * {
 *   name = "nixos-configurations/gnome-extensions/default.nix";
 *   purpose = "configure the GNOME desktop manager by importing and setting options";
 * };
 */

{ ... }: {
  imports = [
    ./extensions
    ./dconf-editor.nix
  ];
}

