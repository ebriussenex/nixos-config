{ pkgs, ... }:

{
  fonts.packages = with pkgs; [
    iosevka
    (iosevka-bin.override { variant = "SS04"; })
    noto-fonts-color-emoji
    noto-fonts-cjk-sans
    nerd-fonts.iosevka
  ];
  fonts.enableDefaultPackages = true;
  fonts.fontconfig = {
    enable = true;
    defaultFonts = {
      emoji = [ "Noto Color Emoji" ];
    };
  };
}
