{
  config,
  pkgs,
  inputs,
  ...
}: {
  users.groups.nerv-staff.gid = 2010;
  users.groups.snuppy.gid = 2005;

  sops.secrets.snuppy-password.neededForUsers = true;
  users.users.snuppy = {
    description = "colon three";
    group = "snuppy";
    isNormalUser = true;
    extraGroups = [
      "users"
      "nerv-staff"
      "petrova"
      "wheel"
      "networkmanager"
      "adbusers"
      "libvirtd"
      "dialout"
      "cdrom"
    ];
    hashedPasswordFile = config.sops.secrets.snuppy-password.path;
    openssh.authorizedKeys.keys = [
      "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAILAz3a8XYJd2KemydzixFSJ+bTGTp/z2c+FGOWnBG/ChAAAABHNzaDo= cassius"
      "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIL9wBf/yUPHtySqUUK5XjACSyLScWq2nysupkmJUAVo0AAAABHNzaDo= gaius"
      "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIDhgerm5Oks4uMvilL54hr3Ez5nm8SpBasz6L3T3qIvJAAAABHNzaDo= longinus"
    ];
  };
}
