/**
 * {
 *   name = "/etc/nixos/configurations/options/cross-host/default.nix";
 *   purpose = "define modules shared for all agents on all machines running NixOS";
 *   originalName = "configuration.nix";
 *   originalPath = "/etc/nixos/configuration.nix";
 * };
 */

{ pkgs, ... }: {
  imports = [
    ./gnu-toolchain.nix  # GNU build tools
    ./crack
    ./file-manipulation.nix
    ./databases
    ./web-development
    ./draw
    ./gnome-extensions
    ./music
    ./security
    ./ios # packages for Linux-IOS compatibility
    ./torrenting
    ./dcim
    ./aliases.nix
    ./vlc.nix
    ./rustup.nix
    ./stream
    ./networking
    ./tools
    ./xdg
    ./discord-bridge.nix # enable rich streaming presence on Vesktop for OBS
  ];

  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone
  time.timeZone = "America/New_York";

  # Select internationalisation properties
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # Enable the X11 windowing system
  services.xserver.enable = true;

  # Enable the GNOME Desktop Environment.
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "alt-intl";
  };

  # Configure console keymap
  console.keyMap = "us";

  # Enable CUPS to print documents
  services.printing.enable = true;

  # Enable sound with pipewire
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # programs.firefox.enable = true;

  ### disable unfree packages
  #   has to be set to `true` if package `discord` (in file `./crack.nix`) is installed
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    neovim
    gnomeExtensions.just-perfection
    git
    gh
    tmux
    # tilix  # terminal emulator; switched to foot
    # foot   # terminal emulator 2; switched to ghostty
    wl-clipboard  #  clipboard for Wayland windowing system
    xdg-utils
    epiphany
    firefox-bin
    ripgrep  # telescope, neovim plugin, dependency
    fd # rust alternative to find, augments Neovim Telescope
    cargo  # rust package manager
    xsel  # selection for X window system; used as a clipboard in neovim
    wev # wayland event viewer for debugging dead keys
  ];

  # nerdfonts: download all fonts
  fonts.packages = [] ++ builtins.filter pkgs.lib.attrsets.isDerivation (builtins.attrValues pkgs.nerd-fonts);

  # exclude packages from set `pkgs.gnome` via pkgs.gnome.<option>
  environment.gnome.excludePackages = with pkgs; [
    geary
    gnome-music
    gnome-tour
    # epiphany # synonym: "Web"
    gnome-shell-extensions
    gnome-console
    gnome-connections
    gnome-contacts
  ];

  # BASH aliases
  programs.bash.shellAliases = {
    ll = "ls -la";
  };

  # enable `flakes` and `nix-command`
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # set default editor to `nvim`
  environment.variables.EDITOR = "nvim";

  # environment.shellAliases = {
  #   lbat = "upower -i /org/freedesktop/UPower/devices/battery_BAT0";
  # };

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "24.05"; # Did you read the comment?
}
