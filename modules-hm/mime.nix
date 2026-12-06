{
  config,
  pkgs,
  inputs,
  ...
}: let
  name = "zen.desktop";
in {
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
