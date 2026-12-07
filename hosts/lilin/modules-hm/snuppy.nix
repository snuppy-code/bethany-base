{
  config,
  pkgs,
  inputs,
  ...
}: {
  home.packages = with pkgs; [
    cobang
    geteduroam
    #geteduroam-cli
  ];
}
