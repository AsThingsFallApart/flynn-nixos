/**
 * {
 *   name = "";
 *   purpose = "keybinds for commenting and uncommenting lines";
 *   inspiredBy = [ "https://github.com/GaetanLepage/nix-config/blob/master/home/modules/tui/neovim/plugins/comment.nix" ];
 * };
 */

 {...}: {
   programs.nixvim = {
     plugins.comment = {
       enable = true;

       settings = {
         opleader.line = "gc";
	 opleader.block = "gb";
       };
     };
   };
 }
