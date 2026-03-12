/**
 * {
 *   name = "nixvim/plugins/vim-sleuth.nix";
 *   purpose = "automatically determine formatting depending on file type";
 *   inspiredBy = [ "https://github.com/nvim-lua/kickstart.nvim/blob/master/init.lua" ];
 * };
 */

{...}: {
  programs.nixvim.plugins.sleuth = {
    enable = true;

    settings = {
      hueristics = 1;
    };
  };
}
