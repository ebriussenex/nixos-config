{ pkgs, ... }:

{
  users.users.zkh = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
      "input"
      "audio"
      "bluetooth"
    ];
    packages = with pkgs; [ tree ];
    shell = pkgs.zsh;
  };
  programs.zsh.enable = true;

  services.gnome.gnome-keyring.enable = true;
  security.pam.services.login.enableGnomeKeyring = true;
  security.pam.services.hyprlock = { };
}
