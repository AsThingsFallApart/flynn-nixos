/**
 * {
 *   name = "gnome/extensions/gnome-bedtime.nix";
 *   purpose = "install and configure the GNOME extension 'gnome-bedtime'";
 * };
 */

{ pkgs, ... }: {
  dconf = {
    enable = true;

    settings."org/gnome/shell" = {
      disable-user-extensions = false;

      enabled-extensions = with pkgs.gnomeExtensions; [
        gnome-bedtime.extensionUuid
      ];
    };
  };
}
