{ ... }:
let
  ghAccessToken = ./secrets/github-token.nix;
in
{
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  nix.settings = {
    auto-optimise-store = true;
  }
  // (
    if builtins.pathExists ghAccessToken then
      {
        access-tokens = [ "github.com=${(import ghAccessToken).token}" ];
      }
    else
      { }
  );
}
