{
  flake.hosts.micolash.system.fileSystems = {
    fileSystems."/" = {
      device = "/dev/disk/by-uuid/87c01d2b-d351-4ad5-a2af-856f70b085c3";
      fsType = "ext4";
    };

    fileSystems."/boot" = {
      device = "/dev/disk/by-uuid/C529-4006";
      fsType = "vfat";
      options = [
        "fmask=0022"
        "dmask=0022"
      ];
    };

    swapDevices = [
      { device = "/dev/disk/by-uuid/f58576e5-170a-4bb7-a9a6-9c674c2a19d8"; }
    ];
  };
}
