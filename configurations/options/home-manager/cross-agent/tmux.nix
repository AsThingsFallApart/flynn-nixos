/**
 *  {
 *    name = "/etc/nixos/configurations/options/home-manager/cross-agent/tmux.nix";
 *    purpose = "configure package 'tmux' for all agents who want it"; 
 *  };
 */

{ ... }: {
  programs.tmux = {
    enable = true;

    baseIndex = 0;
    clock24 = true;
    keyMode = "vi";
    terminal = "screen-256color";  # default terminal is "screen" which has no colors
    escapeTime = 10;
    extraConfig = ''
      set -g status off
      set-option -sa terminal-features ',xterm-256color:RGB'
    '';
  };
}
