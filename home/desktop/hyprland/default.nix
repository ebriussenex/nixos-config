{ ... }:

{
  imports = [
    ./plugins.nix
  ];
  home.file.".config/hypr" = {
    source = ./config;
    recursive = true;
  };
}
