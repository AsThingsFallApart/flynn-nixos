/**
 * {
 *   name = "nixos-configurations/gnome-extensions/extensions/gnome-bedtime.nix";
 *   purpose = "install and configure the GNOME extension 'gnome-bedtime'";
 * };
 */

{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    gnomeExtensions.gnome-bedtime
  ];
}

