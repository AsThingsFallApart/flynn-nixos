/**
 * {
 *   name = "/etc/nixos/configurations/options/home-manager/cross-agent/nixvim/settings.nix";
 *   purpose = "set classical vi/vim options";
 *   inspiredBy = [ "https://github.com/GaetanLepage/nix-config/blob/master/home/modules/tui/neovim/options.nix" "https://github.com/nvim-lua/kickstart.nvim/blob/master/init.lua"];
 * };
 */
{
  programs.nixvim = {
    clipboard = {
      # keep system keyboard and vim keyboard separate
      register = "unnamed";

      # use package `wl-clipboard` as clipboard provider
      #	  only works if environment variable 'WAYLAND_DISPLAY' is set
      # providers.wl-copy.enable = true;
      providers.xsel.enable = true;
    };

    # colorschemes.ayu.enable = true;
    # colorschemes.base16.enable = true;
    # colorschemes.base16.colorscheme = "tokyo-night-terminal-dark";
    # colorscheme = "vim";
    colorschemes.gruvbox.enable = true;

    opts = {
      updatetime = 100;  # somemthing to do with "faster completion
      number = true;  # enable line numbers as action ":set number" would
      swapfile = true;  # save buffer changes in intermediate "swap files" as backups
      undofile = true;  # save undo history in intermediate "undo files" as backups
      incsearch = true;  # incremental search: show matches for partly typed queries
      inccommand = "split";  # search and replace (":%s"): preview changes in quickfix list
      ignorecase = false;  # queries are case-sensitive: pass the "g" flag to ignore case
      smartcase = false;  # do not override `ignorecase` if search pattern has uppercase
      scrolloff = 8;  # number of screen lines to show around the cursor
      cursorline = false;  # highlight the screen line of the cursor
      cursorcolumn = false;  # highlight the screen column of the cursor
      signcolumn = "no";  # sign column visibility, the leftmost-column next to numbers
      fileencoding = "utf-8";  # file-content encoding for the current buffer
      termguicolors = true;  # enables 24-bit RGB color in the Terminal User Interface (?)
      wrap = true;  # line-wrapping when line.length > terminal.columns.length
      breakindent = true;  # wrapped lines maintain their line's indentation

      ## tab options
      tabstop = 4;  # number of spaces a <Tab> in the text stands for (local to buffer)
      shiftwidth = 4;  # number of spaces used for each step of (auto)indent (local)
      expandtab = false;  # expand <Tab> to spaces in Insert mode (local)
      autoindent = true;

      ## configure how new splits should be opened
      splitbelow = true;

      ## sets how neovim will display certain whitespace characters in the editor
      list = true;
      listchars = {
        tab = "» ";
	trail = "·";
	nbsp = "␣";
      };

      ## helpers for width-sensititve formatting
      # colorcolumn = "50";  # highlight the x'th column where `x` is an integer wrapped in double quotes
      textwidth = 0;  # max length for a line; auto-break when line.width > textwidth; 0 => no max width
    };

    globals = {
      # have_nerd_font = true;
      # haveNerdFont = true;
    };
  };
}
