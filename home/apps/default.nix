{
  pkgs,
  qml-language-server,
  quickshell,
  rustowl,
  hyprqt6engine,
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
    ripdrag
    nushell
    fastfetch
    kdePackages.qttools
    dig
    tcpdump
    claude-code
    xh
    starship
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
    # quickshell
    qt6.qtdeclarative
    # rust
    rustc
    cargo
    rust-analyzer
    rustfmt
    clippy
    lldb
    vscode-extensions.vadimcn.vscode-lldb
    cargo-watch
    cargo-edit
    cargo-expand
    cargo-nextest
    cargo-audit
    cargo-deny
    bacon
    taplo
  ];

  guiApps = with pkgs; [
    kitty
    obsidian
    telegram-desktop
    bluetui
    element-desktop
    keepassxc
    anki
    kdePackages.okular
    spotify
    vesktop
    # yazi
    ffmpegthumbnailer
    (python3.withPackages (ps: [
      ps.dbus-python
      ps.pygobject3
    ]))
  ];

  networkTools = with pkgs; [
    wireguard-tools
  ];

  fonts = with pkgs; [
    iosevka
  ];
  desktop = with pkgs; [
    papirus-icon-theme
    bibata-cursors
    # xdg
    xdg-desktop-portal-gtk
  ];
  flakes = [
    qml-language-server.packages.${pkgs.stdenv.hostPlatform.system}.default
    (quickshell.packages.${pkgs.stdenv.hostPlatform.system}.default.override {
      withPipewire = true;
      withHyprland = true;
      withWayland = true;
    })
    rustowl.packages.${pkgs.stdenv.hostPlatform.system}.default
    hyprqt6engine.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
  customPkgs = builtins.attrValues (import ../../pkgs/default.nix { inherit pkgs; });
in
{
  imports = [
    ./git.nix
    ./ghostty
    ./brave.nix
  ];
  home.packages =
    shellTools ++ devTools ++ desktop ++ guiApps ++ networkTools ++ fonts ++ flakes ++ customPkgs;
}
