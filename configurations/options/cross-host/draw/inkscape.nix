/**
 * {
 *   name = "nixos-configurations/cross-host/draw/inkscape.nix";
 *   purpose = "enable Inkscape, an Scalable Vector Graphics (SVG) graphical editor";
 * };
 */

{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    inkscape
  ];
}
