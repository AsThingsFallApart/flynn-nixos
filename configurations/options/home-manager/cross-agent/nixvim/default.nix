/**
 * {
 *  name = "/etc/nixos/configurations/options/home-manager/cross-agent/nixvim/default.nix"
 *  purpose = "entrypoint for nixvim configuration";
 * }
 */

{ ... }: {
  imports = [
    ./settings.nix
    ./plugins
    ./keymappings.nix
    ./autocommands.nix
    ./completion.nix
  ];

  programs.nixvim = {
    enable = true;
    defaultEditor = true;

    performance = {
      combinePlugins = {
        enable = true;
      };
      byteCompileLua.enable = true;
    };

    luaLoader.enable = true;
  };
}

