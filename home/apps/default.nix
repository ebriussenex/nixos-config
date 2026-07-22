{ pkgs, ... }:

let
  shellTools = with pkgs; [
    unzip
    ripgrep
    zoxide
    fzf
    curl
    wget
    vim
    tree
    git
  ];

  devTools = with pkgs; [
    gcc
    gnumake
    tree-sitter
    nodejs
    fd
    nixfmt
    nixd
    neovim
    nix-output-monitor
    sops
    age
  ];

  guiApps = with pkgs; [
    kitty
    brave
    obsidian
    telegram-desktop
  ];

  networkTools = with pkgs; [
    wireguard-tools
  ];

  fonts = with pkgs; [
    iosevka
  ];
in
{
  imports = [
    ./git.nix
    ./ghostty
  ];
  home.packages = shellTools ++ devTools ++ guiApps ++ networkTools ++ fonts;

  programs.firefox.enable = true;
}
