/**
 * {
 *   name = "/etc/nixos/nixos-configurations/cross-host/crack/discord.nix";
 *   purpose = "enable software that will ruin your life";
 * };
 */

{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    # discord  # requires unfree software to be allowed (enabled)
  ];
}
