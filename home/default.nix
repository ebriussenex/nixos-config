{ ... }:

{
  imports = [
    ./shell
    ./desktop
    ./apps
    ./settings
  ];

  home.stateVersion = "26.05";
  home.username = "zkh";
  home.homeDirectory = "/home/zkh";

  programs.home-manager.enable = true;
}
