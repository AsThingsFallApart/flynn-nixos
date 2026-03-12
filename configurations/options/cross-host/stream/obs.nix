/*
 * {
 *  name = "/etc/nixos/configurations/options/cross-host/stream/obs.nix";
 *  purpose = "enable streaming";
 * };
 */

{ pkgs, ... }: {
  programs.obs-studio = {
    enable = true;

    plugins = with pkgs.obs-studio-plugins; [
      wlrobs
      obs-backgroundremoval
      obs-pipewire-audio-capture
      obs-vaapi # optional AMD hardware acceleration
      obs-gstreamer
      obs-vkcapture
    ];
  };
}
