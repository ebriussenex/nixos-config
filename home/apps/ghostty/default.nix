{ ... }:

{
  programs.ghostty = {
    enable = true;
    enableZshIntegration = true;
    installVimSyntax = true;
    systemd = {
      enable = true;
    };
  };
  home.file.".config/ghostty/config" = {
    source = ./config;
    force = true;
  };
  home.sessionVariables.TEST_GHOSTTY = "hello";
}
