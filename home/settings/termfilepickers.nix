{ xdg-desktop-portal-termfilepickers, pkgs, ... }: {
  services.xdg-desktop-portal-termfilepickers =
    let
      termfilepickers =
        xdg-desktop-portal-termfilepickers.packages.${pkgs.stdenv.hostPlatform.system}.default.override
          {
            replaceYazi = false;
          };
    in
    {
      enable = true;
      package = termfilepickers;
      config.terminal_command = [ "${pkgs.ghostty}/bin/ghostty" ];
    };
}
