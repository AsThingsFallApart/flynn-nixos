/**
 * {
 *   name = "/etc/nixos/configurations/options/home-manager/cross-agent/nixvim/telescope.nix";
 *   purpose = "enable plugin `telescope` for in-vim, GUI navigation";
 *   inspiredBy = [ "https://github.com/GaetanLepage/nix-config/blob/master/home/modules/tui/neovim/plugins/telescope.nix" "https://github.com/nvim-lua/kickstart.nvim/blob/master/init.lua"];
 * };
 */

{...}: {
  programs.nixvim = {
    plugins.telescope = {
      enable = true;

      keymaps = {
        # find files using Telescope command-line sugar
	"<leader>sf" = "find_files";
	"<leader>sg" = "live_grep";
	"<leader>sb" = "buffers";
	"<leader>fh" = "help_tags";
	"<leader>fd" = "diagostics";
      };

      settings.defaults = {
        file_ignore_patterns = [
	  "^.git/"
	  "^.mypy_cache/"
	  "^__pycache__/"
	  "^output/"
	  "^data/"
	  "%.ipynb"
	];
	set_env.COLORTERM = "truecolor";
      };
    };
  };
}
