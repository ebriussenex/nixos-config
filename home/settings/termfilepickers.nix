## WARN: doesn't work - creates bad files for portals, not compatible =(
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

  xdg.desktopEntries.yazi = {
    name = "Yazi";
    exec = "ghostty -e yazi %u";
    terminal = false;
    mimeType = [ "inode/directory" ];
    categories = [
      "System"
      "FileManager"
    ];
  };

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "inode/directory" = [ "yazi.desktop" ];
    };
  };
}
