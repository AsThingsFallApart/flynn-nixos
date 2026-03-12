/**
 * {
 *   name = "home-manager/music/spotifyd.nix";
 *   purpose = "define Nix store alias to download, configure package `spotifyd`";
 * };
 */

{ ... }: {
  services.spotifyd = {
    enable = true;

    # settings = {};
  };
}
