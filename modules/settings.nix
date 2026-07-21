{ ... }:
{
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  nix.settings = {
    auto-optimise-store = true;
    access-tokens = [
      "github.com=$(cat /run/secrets/github_token)"
    ];
  };
}
