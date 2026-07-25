{
  pkgs,
  qml-language-server,
  quickshell,
  ...
}:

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
    jq
    bottom
    impala
    wiremix
    # yazi
    ffmpeg
    poppler
    p7zip
    unrar
    imagemagick
    resvg
    ouch
    bat
    glow
    eza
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
    qt6.qtdeclarative
    # rust
    rustc
    cargo
    rust-analyzer
    rustfmt
    clippy
    lldb
    cargo-watch
    cargo-edit
    cargo-expand
    cargo-nextest
    cargo-audit
    cargo-deny
    bacon
    # yazi
    ffmpegthumbnailer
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
  flakes = [
    qml-language-server.packages.${pkgs.stdenv.hostPlatform.system}.default
    (quickshell.packages.${pkgs.stdenv.hostPlatform.system}.default.override {
      withPipewire = true;
      withHyprland = true;
      withWayland = true;
    })

  ];
in
{
  imports = [
    ./git.nix
    ./ghostty
  ];
  home.packages = shellTools ++ devTools ++ guiApps ++ networkTools ++ fonts ++ flakes;
}
