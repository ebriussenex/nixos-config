{ config, ... }:

{
  programs.git = {
    enable = true;
    settings = {
      init.defaultBranch = "master";
      pull.rebase = false;
      include.path = config.sops.secrets.git_id.path;
    };
  };
}
