{ pkgs, ... }:

{
  home.packages = with pkgs; [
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
    libnotify
    hyprshot
    hyprcursor
    xcur2png
  ];
}
