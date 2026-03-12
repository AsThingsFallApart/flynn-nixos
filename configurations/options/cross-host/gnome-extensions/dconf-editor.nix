/**
 * {
 *   name = "system-wide/gnome-extensions/dconf-editor.nix";
 *   purpose = "enable package 'dconf-editor'";
 * };
 */

{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    dconf-editor
  ];
}
