/**
 * {
 *   name = "/etc/nixos/configurations/options/home-manager/cross-agent/nixvim/plugins/treesitter.nix";
 *   inspiredBy = "https://github.com/GaetanLepage/nix-config/blob/master/home/modules/tui/neovim/plugins/treesitter.nix";
 * };
 */

{
  programs.nixvim.plugins = {
    treesitter = {
      enable = true;
      # ensure_installed = "all";

      nixvimInjections = true;

      settings = {
        highlight.enable = true;
	indent.enable = true;
      };

      # folding = true;
    };

    treesitter-refactor = {
      # 2026-03-12: imcompatible with treesitter-nvims main branch
      # see https://github.com/GaetanLepage/nix-config/blob/master/modules/home/dev/_dev/programs/neovim/plugins/treesitter.nix
      # enable = true;
      enable = false;

      settings = {
	highlight_definitions = {
	  enable = true;
	  # Set to false if you have an `updatetime` of ~100ms
	  clear_on_cursor_move = false;
	};
      };
    };

    # 2026-03-12: imcompatible with treesitter-nvims main branch
    # hmts.enable = true;
  };
}
