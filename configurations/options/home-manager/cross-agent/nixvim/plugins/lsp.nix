/**
 * {
 *   name = "/etc/nixos/configurations/options/home-manager/nixvim/plugins/lsp.nix"
 *   purpose = "enable and configure neovim plugins `lsp-format` and `lsp`";
 *   inspiredBy = [ "https://github.com/GaetanLepage/nix-config/blob/master/home/modules/tui/neovim/plugins/lsp.nix" ];
 * };
 */

{...}: {
  programs.nixvim = {
    plugins = {
      lsp-format = {
        # enable = true;
	lspServersToEnable = "all";

	settings = {
	  # define formatting for TypeScript files (".ts"); formatting happens on save
	  typescript = {
	    tab_width = 2;
	  };
	};
      };

      # access lua's table "vim.lsp"
      lsp = {
        enable = true;

	keymaps = {
	  silent = true;
	  diagnostic = {
	    # navigate in diagnostics
	    "<leader>k" = "goto_prev";
	    "<leader>j" = "goto_next";
	  };

	  lspBuf = {
	    gd = "definition";
	    gD = "references";
	    gt = "type_definition";
	    gi = "implementation";
	    K = "hover";
	    "<F2>" = "rename";
	  };
	};

	servers = {
	  clangd.enable = true;  # language server for ".c" (C) files
	  texlab.enable = true;  # language server for ".tex" (LaTeX) files
	  rust_analyzer = {
	    enable = true;  # lanauge server for ".rs" (Rust) files
	    installCargo = true;  # `cargo` is Rust's official package manager
	    installRustc = true;  # `rustc` is Rust's official compiler
	  };
	  nixd.enable = true;  # language server for ".nix" (Nix) files
	  markdown_oxide.enable = true;  # language server for ".md" (Markdown) files

          ## web development
	  ts_ls.enable = true;  # language server for ".ts" (TypeScript) files
	  cssls.enable = true;  # language server for ".css" (CSS) files
	  html.enable = true;  # language server for ".html" (HTML) files
	};
      };
    };
  };
}
