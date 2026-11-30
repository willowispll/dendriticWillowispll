{ self, ... }: {
  flake.hosts.ebrietas.services.bluetooth = {
    imports = [ self.inputs.finix.nixosModules.bluetooth ];
    services.bluetooth.enable = true;
  };
}
