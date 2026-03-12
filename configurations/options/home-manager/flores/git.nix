/**
 * {
 *   name = "/etc/nixos/configurations/options/home-manager/flores/git.nix";
 *   purpose = "declare git identity and default branch for agent 'flores'";
 * };
 */

{ ... }: {
  programs.git = {
    enable = true;
    settings = {
      user = {
        email = "asthingsfallapart@gmail.com";
        name = "Greg Flynn";
      };
      init.defaultBranch = "trunk";
    };
  };
}
