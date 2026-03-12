/**
 * {
 *   name = "nixvim/plugins/web-devicons.nix";
 *   purpose = "enable web-devicons manually instead of as dependencies of other plugins";
 * };
 */

{...}: {
  programs.nixvim.plugins.web-devicons.enable = true;
}
