/**
 * file `dconf.nix`
 *
 * { purpose: "configure GNOME apps through the key-value registry 'dconf'"; };
 */

{ pkgs, ...}: {
  # "dconf" is a file containing key-value pairs; these pairs represent settings of applications and their variants
  dconf = {
    enable = true;

    settings = {
      "org/gnome/desktop/interface".color-scheme = "prefer-dark";

      ## define custom keybinds
      "org/gnome/settings-daemon/plugins/media-keys" = {
        custom-keybindings = [
          "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/"
          "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1/"
          "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom2/"
        ];
      };

      "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0" = {
        binding = "<Control><Alt>t";
	command = "ghostty";
	name = "open ghostty terminal emulator";
      };

      "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1" = {
        binding = "<Contol><Alt>g";
	command = "dconf write /org/gnome/shell/extensions/bedtime-mode/bedtime-mode-active true";
	name = "enable screen grayscale";
      };

      "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom2" = {
        binding = "<Contol><Alt>h";
	command = "dconf write /org/gnome/shell/extensions/bedtime-mode/bedtime-mode-active false";
	name = "disable screen grayscale";
      };

      "org/gnome/shell" = {
	disable-user-extensions = false;
	enabled-extensions = [
	  # put UUIDs of extensions that you want to enable here
	  pkgs.gnomeExtensions.just-perfection.extensionUuid
	  # pkgs.gnomeExtensions.gnome-bedtime.extensionUuid
	];
      };

      ## configure individual shell extensions
      "org/gnome/shell/extensions/just-perfection" = {
	# options grouped under just-perfection's setting "Super Minimal"
	# 	made visible with command "dconf watch /" executed then changing settings in the "Extensions" GUI
	panel = false;
	background-menu = false;
	controls-manager-spacing-size = 22;
	dash = false;
	double-super-to-appgrid = false;
	osd = false;
	panel-in-overview = false;
	ripple-box = false;
	search = false;
	startup-status = 0;
	window-demands-attention-focus = true;
	window-picker-icon = false;
	window-preview-caption = false;
	window-preview-close-button = false;
	workspace = false;
	workspace-popup = false;
	workspaces-in-app-grid = false;
	theme = true;
	workspace-background-corner-size = 15;
      };

      "org/gnome/shell/extensions/gnome-bedtime" = {
        enable = true;
      };

      ## system package `tilix` configuration for person `loser`
      "com/gexperts/Tilix" = {
	window-style = "borderless";
	terminal-title-style = "none";
	window-save-state = false;
      };

      # system package `tilix` configuration, profile `2b7c4080-0ddd-46c5-8f23-563fd3ba789d` for person `loser`
      "com/gexperts/Tilix/profiles/2b7c4080-0ddd-46c5-8f23-563fd3ba789d" = {
	visible-name = "default";
	background-transparency-percent = 25;
	bold-is-bright = false;  # why: colors should be colors; no hidden behavior
	show-scrollbar = false;
	use-system-font = false;
	font = "Monospace 12";
      };
    };
  };
}
