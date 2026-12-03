{
  config,
  pkgs,
  inputs,
  ...
}: {
  users.groups.handygirl.gid = 2017;

  users.users.handygirl = {
    description = "remote builder user";
    group = "handygirl";
    isSystemUser = true;
    extraGroups = [
    ];
    openssh.authorizedKeys.keys = [
      "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAILAz3a8XYJd2KemydzixFSJ+bTGTp/z2c+FGOWnBG/ChAAAABHNzaDo= cassius"
      "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIL9wBf/yUPHtySqUUK5XjACSyLScWq2nysupkmJUAVo0AAAABHNzaDo= gaius"
      "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIDhgerm5Oks4uMvilL54hr3Ez5nm8SpBasz6L3T3qIvJAAAABHNzaDo= longinus"
    ];
  };
}
