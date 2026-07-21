{ pkgs, ... }:

{
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
    withUWSM = true;
  };

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-hyprland ];
  };

  security.polkit.enable = true;

  environment.systemPackages = with pkgs; [
    waybar
    rofi
    dunst
    hyprpaper
    hyprlock
    hypridle
    networkmanagerapplet
    wl-clipboard
    grim
    slurp
    hyprpicker
    quickshell
  ];
}
