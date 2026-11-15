{ self, ... }: {
  flake.hosts.ebrietas.services.chronyd = {
    imports = [ self.inputs.finix.nixosModules.chronyd ];
    services.chrony.enable = true;
  };
}
