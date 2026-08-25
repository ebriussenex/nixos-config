{ pkgs, ... }:
let
  hyprlandStubsPath = "${pkgs.hyprland}/share/hypr/stubs";
in
{
  imports = [
    ./plugins.nix
  ];

  home.file.".config/hypr/.luarc.json" = {
    text = builtins.toJSON {
      workspace.library = [ hyprlandStubsPath ];
    };
  };

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-hyprland ];
    config.hyprland = {
      default = [ "hyprland" ];
      "org.freedesktop.impl.portal.FileChooser" = [ "termfilepickers" ];
      "org.freedesktop.impl.portal.GlobalShortcuts" = [ "hyprland" ];
      "org.freedesktop.impl.portal.ScreenCast" = [ "hyprland" ];
      "org.freedesktop.impl.portal.Settings" = [ "hyprland" ];
    };
  };

}
