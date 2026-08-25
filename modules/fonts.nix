{ pkgs, ... }:

{
  fonts = {
    packages = with pkgs; [
      iosevka
      (iosevka-bin.override { variant = "SS04"; })
      (iosevka-bin.override { variant = "Aile"; })
      (iosevka-bin.override { variant = "Etoile"; })
      noto-fonts-color-emoji
      noto-fonts-cjk-sans
      nerd-fonts.iosevka
      liberation_ttf
    ];
    enableDefaultPackages = false;
    fontconfig = {
      enable = true;
      defaultFonts = {
        emoji = [ "Noto Color Emoji" ];
        sansSerif = [ "Iosevka Aile" ];
        serif = [ "Iosevka Etoile" ];
        monospace = [ "Iosevka Fixed SS04" ];
      };
      localConf = ''
        <?xml version="1.0"?>
        <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
        <fontconfig>
          <selectfont>
            <rejectfont>
              <glob>*dejavu*</glob>
            </rejectfont>
          </selectfont>
        </fontconfig>
      '';
    };
  };
}
