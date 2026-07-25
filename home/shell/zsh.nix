{ pkgs, ... }:

{
  home.sessionPath = [
    "$HOME/bin"
    "/usr/local/bin"
    "$HOME/zig/zig-x86_64-linux-0.16.0"
    "$HOME/.local/bin"
    "$HOME/go/bin"
    "$HOME/.ghcup/bin"
  ];

  home.sessionVariables = {
    GOPATH = "$HOME/go";
    MANPATH = "/usr/local/man:$MANPATH";
    LANG = "en_US.UTF-8";
    EDITOR = "nvim";
    QMLLS_BUILD_DIRS = "/run/current-system/sw/lib/qt-6/qml/";
    QML_IMPORT_PATH = "/run/current-system/sw/lib/qt-6/qml/";
  };

  home.packages = with pkgs; [ gh ];

  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      nixconf = "cd /etc/nixos && nvim";
      nixapply = "cd /etc/nixos && sudo nixos-rebuild switch --flake .#zkh --log-format internal-json -v |& nom --json";
      nixgc = "nix-collect-garbage -d";
    };

    oh-my-zsh = {
      enable = true;
      theme = "clean";
      plugins = [
        "git"
        "z"
        "kubectl"
      ];
    };

    initContent = ''
      [ -f "/home/zkh/.ghcup/env" ] && . "/home/zkh/.ghcup/env"
      [[ ! -r '/home/zkh/.opam/opam-init/init.zsh' ]] || source '/home/zkh/.opam/opam-init/init.zsh' > /dev/null 2> /dev/null

      if command -v gh &> /dev/null; then
        eval "$(gh completion -s zsh)"
      fi
    '';
  };
}
