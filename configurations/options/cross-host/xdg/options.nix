/**
 * {
 *   name = "/etc/nixos/configurations/options/cross-host/xdg/options.nix";
 *   purpose = "set some xdg options";
 * };
 */

{ pkgs, ... }: {
  # 'portal' block written to enable discord rich streaming presence
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config.common.default = "*"; # ensures portals are used for window detection
  };
}
