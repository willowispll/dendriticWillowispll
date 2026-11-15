{ self, ... }: {
  flake.hosts.ebrietas.services.polkit = {
    imports = [ self.inputs.finix.nixosModules.polkit ];
    services.polkit.enable = true;
  };
}
