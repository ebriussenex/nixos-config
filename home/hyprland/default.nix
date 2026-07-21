{ ... }:

{
  home.file.".config/hypr" = {
    source = ./dotfiles;
    recursive = true;
  };
}
