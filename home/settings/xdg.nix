{ ... }:

{
  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "inode/directory" = [ "yazi.desktop" ];
      "x-scheme-handler/tg" = [ "org.telegram.desktop.desktop" ];
      "x-scheme-handler/tonsite" = [ "org.telegram.desktop.desktop" ];
      "application/pdf" = [ "org.kde.okular.desktop" ];
    };
    associations.added = {
      "x-scheme-handler/tg" = [ "org.telegram.desktop.desktop" ];
      "x-scheme-handler/tonsite" = [ "org.telegram.desktop.desktop" ];
    };
  };

  xdg.desktopEntries.yazi = {
    name = "Yazi";
    exec = "ghostty -e yazi %u";
    terminal = false;
    mimeType = [ "inode/directory" ];
    categories = [
      "System"
      "FileManager"
    ];
  };
}
