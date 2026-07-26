{ ... }:
{
  programs.brave = {
    enable = true;
  };

  home.file.".config/brave-flags.conf".text = ''
    --gtk-version=4
  '';
}
