/**
 * {
 *   name: "/etc/nixos/configurations/options/home-manager/cross-agent/nixvim/keymappings.nix";
 *   purpose: "define keymappings for neovim";
 * };
 */

{ ... }: {
  programs.nixvim = {
    globals = {
      mapleader = " ";
      maplocalleader = " ";
    };

    keymaps = [
      {
	key = "<Space>";
        action = "<NOP>";
	options = {
	  desc = "map space bar to an operation that produces nothing";
	  silent = true;
	};
      }
      {
	key = "<esc>";
        action = ":noh<CR>";
	options = {
	  desc = "key `esc` clears search results";
	  silent = true;
	};
      }
      {
	key = "<C-c>";
        action = ":b#<CR>";
	options = {
	  desc = "switch to most recent file";
	};
      }
      {
	key = "<leader>q";
        action.__raw = ''
	  vim.diagnostic.setloclist
	'';
	options = {
	  desc = "open diagnostic [q]uickfix list";
	};
      }
      {
	key = "<left>";
        action = "<cmd>echo \"use h to move!!\"<CR>";
	mode = [ "n" ];
      }
      {
	key = "<right>";
        action = "<cmd>echo \"use l to move!!\"<CR>";
	mode = [ "n" ];
      }
      {
	key = "<up>";
        action = "<cmd>echo \"use k to move!!\"<CR>";
	mode = [ "n" ];
      }
      {
	key = "<down>";
        action = "<cmd>echo \"use j to move!!\"<CR>";
	mode = [ "n" ];
      }
      # Harpoon
      {
        key = "<leader>a";
        action.__raw = "function() require'harpoon':list():add() end";
        mode = "n";
      }
      {
        key = "<C-e>";
        action.__raw = "function() require'harpoon'.ui:toggle_quick_menu(require'harpoon':list()) end";
        mode = "n";
      }
      {
        key = "<C-j>";
        action.__raw = "function() require'harpoon':list():select(1) end";
        mode = "n";
      }
      {
        key = "<C-k>";
        action.__raw = "function() require'harpoon':list():select(2) end";
        mode = "n";
      }
      {
        key = "<C-l>";
        action.__raw = "function() require'harpoon':list():select(3) end";
        mode = "n";
      }
      {
        key = "<C-m>";
        action.__raw = "function() require'harpoon':list():select(4) end";
        mode = "n";
      }
    ];
  };
}
