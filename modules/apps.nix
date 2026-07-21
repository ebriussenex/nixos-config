{ pkgs, ... }:

let
  shellTools = with pkgs; [
    unzip
    ripgrep
    zoxide
    fzf
    fd
    curl
    wget
    vim
    tree
    git
    zsh
    killall
  ];
  devTools = with pkgs; [
    gcc
    gnumake
    tree-sitter
    nodejs
    nixfmt-rfc-style
    nixd
    go
    opam
    # haskell
    ghc
    haskell-language-server
    cabal-install
    # qml
    qt6.qtdeclarative
  ];
  apps = with pkgs; [
    ghostty
    kitty
    brave
    obsidian
    telegram-desktop
    neovim
    bottom
  ];
  fonts = with pkgs; [
    iosevka
  ];
  networkTools = with pkgs; [
    wireguard-tools
  ];
in
{
  environment.systemPackages = shellTools ++ devTools ++ apps ++ fonts ++ networkTools;
}
