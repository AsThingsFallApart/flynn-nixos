/**
 * {
 *  name = "/etc/nixos/configurations/options/cross-host/tools/command-not-found.nix";
 *  purpose = "disable package 'command-not-found' to solve conflict with 'nix-index'";
 * };
 */

{ ... }: {
  programs.command-not-found.enable = false;
}
