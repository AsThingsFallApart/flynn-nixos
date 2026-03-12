/**
 * {
 *   name = "home-manager/music/default.nix";
 *   purpose = "define packages for playing and displaying music";
 * };
 */

{ ... }: {
  imports = [
    ./spotifyd.nix
    ./spotify-player.nix
  ];
}
