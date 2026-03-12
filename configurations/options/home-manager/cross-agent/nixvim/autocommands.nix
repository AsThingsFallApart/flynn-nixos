/**
 * {
 *   name = "nixvim/autocommands.nix";
 *   purpose = "define events and the actions they trigger";
 *   inspiredBy = [ "https://github.com/GaetanLepage/nix-config/blob/master/home/modules/tui/neovim/autocommands.nix" "https://github.com/nvim-lua/kickstart.nvim/blob/master/init.lua" ];
 * };
 */

{...}: {
  programs.nixvim.autoCmd = [
    # vertically center document when entering insert mode
    {
      event = "InsertEnter";
      command = "norm zz";
    }

    # open help in a verical split
    {
      event = "FileType";
      pattern = "help";
      command = "wincmd L";
    }

    # enable spellcheck for some filetypes
    {
      event = "FileType";
      pattern = [
        "markdown"
      ];
      command = "setlocal spell spelllang=en";
    }

    # hightlight yanked text on yank
    {
      event = "TextYankPost";
      callback = {
        __raw = ''
	  function()
	    vim.highlight.on_yank()
	  end
	'';
      };
    }
  ];
}
