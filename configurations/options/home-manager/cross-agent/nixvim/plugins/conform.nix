/**
 * {
 *   name = "nixvim/plugins/conform.nix";
 *   purpose = "enable and configure `conform`, a code formatter plugin for neovim";
 *   inspiredBy = [ "https://github.com/nvim-lua/kickstart.nvim/blob/master/init.lua" "https://github.com/nix-community/nixvim/blob/e680b367c726e2ae37d541328fe81f8daaf49a6c/plugins/by-name/conform-nvim/default.nix#L160" ];
 * };
 */

{ ... }: {
  programs.nixvim.plugins.conform-nvim = {
    enable = true;

    settings = {
      formatters_by_ft = {
        javascript = {
          __unkeyed-1 = "prettierd";
          timeout_ms = 2000;
          stop_after_first = true;
        };

        rust = {
          __unkeyed-1 = "rustfmt";
          timeout_ms = 2000;
          stop_after_first = true;
        };
      };

      format_on_save = ''
        function(bufnr)
          -- disable "format_on_save lsp_fallback" for languages that don't
          -- have a well standardized coding style
          local disable_filetypes = { c = true, cpp = true }
          local lsp_format_opt

          if disable_filetypes[vim.bo[bufnr].filetype] then
            lsp_format_opt = 'never'
          else
            lsp_format_opt = 'fallback'
          end

          return {
            timeout_ms = 200,
            lsp_format = lsp_format_opt,
          }
        end
      '';

      log_lvel = "warn";
      notify_on_error = true;
      notify_no_formatters = false;
    };
  };
}
