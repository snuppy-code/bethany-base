{
  config,
  inputs,
  ...
}: {
  imports = [
    ./modules/hardware-configuration.nix
    ./modules/os.nix
    ./modules/udev-rules.nix
    ./modules/gpu.nix
    ./modules/cuda.nix
    ./modules/common-apps.nix
    ./modules/builder-user.nix
    inputs.sops-nix.nixosModules.sops
    inputs.nvf.nixosModules.default
    inputs.stylix.nixosModules.stylix
    inputs.home-manager.nixosModules.home-manager
    inputs.nix-flatpak.nixosModules.nix-flatpak
    inputs.qml-crap.nixosModules.default
    ../../common-modules.nix
    ../../modules/niri.nix
    ../../modules/niri-dynamic-windows
    # ../../modules/coolercontrol.nix
    # ../../modules/syncthing.nix
    {
      home-manager.users.snuppy = {
        imports = [
          ./modules-hm/snuppy.nix
          ../../modules-hm/mpd.nix
          inputs.qml-crap.homeModules.default
          ../../modules-hm/qml-crap.nix
          ../../modules-hm/ashell.nix
          ../../modules-hm/syncthing.nix
          ../../modules-hm/sops.nix
          ../../modules-hm/mime.nix
        ];
      };
    }
  ];
}
