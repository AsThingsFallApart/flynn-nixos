/**
 * {
 *   name = "/etc/nixos/configurations/options/home-manager/cross-agent/nixvim/plugins/harpoon.nix";
 *   purpose = "navigate between files via jumps";
 * };
 */

{...}: {
  programs.nixvim.plugins.harpoon = {
    enable = true;
    enableTelescope = true;  # enable harpoon-telescope integration
  };
}

