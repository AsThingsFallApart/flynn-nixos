/**
 * {
 *   name = "nixvim/plugins/which-key.nix";
 *   purpose = "enable neovim plugin `which-key`";
 *   inspiredBy = [ "https://github.com/nvim-lua/kickstart.nvim/blob/master/init.lua" ];
 * };
 */

{...}: {
  programs.nixvim.plugins.which-key = {
    enable = true;

    settings.spec = [
      {
        __unkeyed-1 = "<leader>s";
	group = "[s]earch";
      }
    ];
  };
}
