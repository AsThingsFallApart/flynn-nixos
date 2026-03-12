/**
 * {
 *   name = "nixos-configurations/gnome-extensions/extensions/default.nix";
 *   purpose = "import all gnome extensions";
 * };
 */

{ ... }: {
  imports = [
    ./gnome-bedtime.nix
  ];
}
