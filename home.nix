{ pkgs, ... }:

{
  home.stateVersion = "26.05";
  home.username = "zkh";
  home.homeDirectory = "/home/zkh";

  home.packages = with pkgs; [
    gh
  ];

  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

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
      # go
      export GOPATH=$HOME/go

      # haskell
      export GHCUPPATH="$HOME/.ghcup/bin"

      # path
      export PATH=$HOME/bin:/usr/local/bin:$HOME/zig/zig-x86_64-linux-0.16.0/:/home/zkh/.local/bin:$GOPATH/bin:$GHCUPPATH:$PATH

      export MANPATH="/usr/local/man:$MANPATH"
      export LANG=en_US.UTF-8
      export EDITOR='nvim'

      [ -f "/home/zkh/.ghcup/env" ] && . "/home/zkh/.ghcup/env"
      [[ ! -r '/home/zkh/.opam/opam-init/init.zsh' ]] || source '/home/zkh/.opam/opam-init/init.zsh' > /dev/null 2> /dev/null

      # qml
      export QMLLS_BUILD_DIRS="/run/current-system/sw/lib/qt-6/qml/"
      export QML_IMPORT_PATH="/run/current-system/sw/lib/qt-6/qml/"

      # gh completion
      if command -v gh &> /dev/null; then
        eval "$(gh completion -s zsh)"
      fi
    '';
  };

  home.file.".config/hypr" = {
    source = ./dotfiles/hypr;
    recursive = true;
  };
}
