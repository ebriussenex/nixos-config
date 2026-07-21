{ ... }:

let
  ghid = ../../secrets/github-id.nix;
in
{
  programs.git = {
    enable = true;
    userName = ghid.home.userName;
    userEmail = ghid.home.userEmail;
    extraConfig = {
      init.defaultBranch = "master";
      pull.rebase = false;
    };
  };
}
