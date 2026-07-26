{ pkgs, ... }:
let
  extraPlugins = {
    reflink = pkgs.fetchFromGitHub {
      owner = "Ape";
      repo = "reflink.yazi";
      rev = "00f0fd0d8100f3a6325144565c7d6449da9c2b99";
      hash = "sha256-RHS1kqDt8GdtnLmq9zifrXNd5fu21AdRQr69ljejunI=";
    };
    what-size = pkgs.fetchFromGitHub {
      owner = "pirafrank";
      repo = "what-size.yazi";
      rev = "179ebf69c9c3ade40cacc0f25e9557a43427c6ca";
      hash = "sha256-7q/45TopqbojNRvYDmP9+hgSGPmiyLHBcV051qpOB2Y=";
    };
    kanagawa = pkgs.fetchFromGitHub {
      owner = "dangooddd";
      repo = "kanagawa.yazi";
      rev = "04985d12842b06bdb3ad5f1b3d7abc631059b7f5";
      hash = "sha256-Yz0zRVzmgbrk0m7OkItxIK6W0WkPze/t09pWFgziNrw=";
    };

  };
in
{
  programs.yazi = {
    enable = true;
    enableZshIntegration = true;
    shellWrapperName = "y";
    plugins = with pkgs.yaziPlugins; {
      inherit
        ## look
        full-border
        ## preview
        piper
        toggle-pane
        ## file actions
        chmod
        sudo
        ## extensions
        ouch
        smart-filter
        mime-ext
        git
        ## yazi actions
        smart-enter
        yafg
        jump-to-char
        relative-motions
        drag
        ## outside files
        mount
        sshfs
        ## clipboard
        wl-clipboard
        smart-paste
        ;
      reflink = extraPlugins.reflink;
      what-size = extraPlugins.what-size;
    };
    flavors = {
      kanagawa = extraPlugins.kanagawa;
    };

    extraPackages = with pkgs; [
      fd
      ripgrep
      bat
      ffmpegthumbnailer
      mediainfo
      ouch
      glow
      eza
      poppler
    ];
  };
}
