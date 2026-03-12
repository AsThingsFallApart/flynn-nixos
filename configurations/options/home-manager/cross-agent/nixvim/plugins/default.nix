/**
 * { 
 *   name = "/etc/nixos/configurations/options/home-manager/cross-agent/nixvim/plugins/default.nix";
 *   purpose = "import modularized Nix expressions for each neovim plugin";
 * };
 */

{...}: {
  imports = [
    ./treesitter.nix
    ./lsp.nix
    ./telescope.nix
    ./web-devicons.nix
    ./which-key.nix
    ./vim-sleuth.nix
    ./comment.nix
    ./harpoon.nix
    ./lualine.nix
    ./conform.nix
    ./mini.nix
  ];
}
