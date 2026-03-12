
/**
 * {
 *   name = "home-manager/music/spotify-player.nix";
 *   purpose = "define Nix store alias to download, configure package `spotify-player`";
 * };
 */

{ ... }: {
  programs.spotify-player = {
    enable = true;

    settings = {
      # enable_notify = true;  # disable gnome pop-ups
      # enable_cover_image_cache = true;  # save album's cover images in a cache folder
    };
  };
}
