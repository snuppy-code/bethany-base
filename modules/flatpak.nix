{
  config,
  pkgs,
  inputs,
  ...
}: {
  services.flatpak.enable = true;

  services.flatpak.packages = [
    "com.modrinth.ModrinthApp"
    "org.deskflow.deskflow"
    "app.zen_browser.zen"
    "io.github.phase1geo.textshine"
  ];

  services.flatpak.update.auto = {
    enable = true;
    onCalendar = "*-*-* 7:00:00"; # 7am
  };
}
