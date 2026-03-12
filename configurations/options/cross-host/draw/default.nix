/**
 * {
 *   name = "nixos-configurations/cross-host/draw/default.nix";
 *   purpose = "import modules useful in drawing pictures, diagrams, etc";
 * };
 */

{ ... }: {
  imports = [
    ./inkscape.nix
  ];
}
