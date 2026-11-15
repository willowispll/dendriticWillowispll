{ self, ... }: {
  flake.hosts.ebrietas.services.ly = {
    imports = [ self.inputs.finix.nixosModules.ly ];
    services.ly.enable = true;
  };
}
