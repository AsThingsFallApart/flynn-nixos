/**
 * {
 *  name = "/etc/nixos/configurations/options/cross-host/tools/nix-index.nix";
 *  purpose = "enable package 'nix-index' for OBS-discord functionality";
 * };
 */

{ ... }: {
  programs.nix-index = {
    enable = true;
    enableBashIntegration = true; # set this option because 'command-not-found' disabled
    enableZshIntegration = true; # set this option because 'command-not-found' disabled
  };
}
