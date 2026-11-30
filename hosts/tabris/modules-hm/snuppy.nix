{
  config,
  pkgs,
  inputs,
  ...
}: let
  #name = "app.zen_browser.zen.desktop"; # tried
  #name = "zen_browser.zen.desktop"; # tried
  name = "zen.desktop";
in {
  home.packages = [
    pkgs.jstest-gtk
  ];

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "application/pdf" = name;
      "text/html" = name;
      "x-scheme-handler/http" = name;
      "x-scheme-handler/https" = name;
      "x-scheme-handler/about" = name;
      "x-scheme-handler/unknown" = name;
    };
  };
}
