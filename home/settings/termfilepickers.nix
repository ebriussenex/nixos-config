{ xdp-termfilepickers, pkgs, ... }:
let
  termfilepickers = xdp-termfilepickers.packages.${pkgs.stdenv.hostPlatform.system}.default.override {
    replaceYazi = false;
  };
in
{
  services.xdg-desktop-portal-termfilepickers = {
    enable = true;
    package = termfilepickers;
    config.terminal_command = [
      "${pkgs.ghostty}/bin/ghostty"
      "-e"
    ];
  };
}
