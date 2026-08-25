{
  walker,
  ...
}:

{
  imports = [
    walker.homeManagerModules.default
  ];

  programs.walker = {
    enable = true;
    runAsService = true;
    config = {
      theme = "kngw";
      close_when_open = true;
      click_to_close = true;
      placeholders = {
        default = {
          input = "search...";
          list = "nothing here";
        };
      };
      providers = {
        default = [ "desktopapplications" ];
        empty = [ "desktopapplications" ];
        prefixes = [
          {
            provider = "websearch";
            prefix = "@";
          }
          {
            provider = "providerlist";
            prefix = ";";
          }
          {
            provider = "clipboard";
            prefix = ":";
          }
          {
            provider = "files";
            prefix = "/";
          }
        ];
      };

      keybinds = {
        close = [
          "Escape"
        ];

        next = [
          "ctrl j"
        ];

        previous = [
          "ctrl k"
        ];

        quick_activate = [
          "alt 1"
          "alt 2"
          "alt 3"
          "alt 4"
        ];
      };
    };
  };
  programs.elephant.provider.websearch.settings = {
    entries = [
      {
        name = "DuckDuckGo";
        url = "https://duckduckgo.com/?q=%TERM%";
        default = true;
      }
      {
        name = "Google";
        url = "https://www.google.com/search?q=%TERM%";
      }
      {
        name = "GitHub";
        url = "https://github.com/search?q=%TERM%";
      }
      {
        name = "Nix Packages";
        url = "https://search.nixos.org/packages?query=%TERM%";
      }
      {
        name = "NixOS Options";
        url = "https://search.nixos.org/options?query=%TERM%";
      }
    ];
  };
}
