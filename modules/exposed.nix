{
  pkgs,
  pkgs-unstable,
  inputs,
  ...
}: {
  networking.firewall.enable = true; # on by default but hey why not just throw that on there

  networking.firewall.interfaces.tailscale0.allowedTCPPorts = [
    22 # ssh on tailscale only
  ];
  services.openssh = {
    package = pkgs-unstable.openssh;
    enable = true;
    openFirewall = false;
    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      X11Forwarding = false;
      AllowUsers = ["snuppy" "handygirl"];
    };
  };

  # todo replace with something dynamically changing
  users.motd = "You think a lot about neural bleed.";
}
