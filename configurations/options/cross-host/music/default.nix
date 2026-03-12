/**
 * {
 *   name = "nixos-configurations/cross-host/music/default.nix";
 *   purpose = "import modules useful in playing music";
 * };
 */

{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    # spotify  # requires unfree packages
    # spotifyd
  ];
}
