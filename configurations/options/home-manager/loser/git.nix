/**
 * {
 *   name = "/etc/nixos/configurations/options/home-manager/loser/git.nix";
 *   purpose = "declare git identity and default branch for agent 'loser'";
 * };
 */

{ ... }: {
  programs.git = {
    enable = true;

    userName = "loser mcmonster";
    userEmail = "losermcmonster@gmail.com";

    # careful: home manager's git options are different from git without home manager
    extraConfig = {
      init.defaultBranch = "trunk";
    };
  };
}
