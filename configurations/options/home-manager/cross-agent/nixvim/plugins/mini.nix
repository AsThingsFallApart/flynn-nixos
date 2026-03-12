/**
 * {
 *   name = "nixvim/plugins/mini.nix";
 *   purpose = "enable neovim plugin 'mini.icons'";
 * };
 */  

{ ... }: {
  programs.nixvim.plugins.mini = {
    enable = true;
  };
}
