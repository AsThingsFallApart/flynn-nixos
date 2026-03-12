/**
 * {
 *   name = "system-wide/gnu-toolchain.nix";
 *   purpose = "install the collection of GNU packages bundled under APT's `build_essentials`";
 *   inspiredBy = [ "https://discourse.nixos.org/t/how-to-set-up-a-nix-shell-with-gnu-build-toolchain-build-essential/38579/3" ];
 * };
 */

{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    gcc
    gnumake
    automake
  ];
}
