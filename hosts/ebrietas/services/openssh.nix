{ self, ... }: {
  flake.hosts.ebrietas.services.openssh = {
    imports = [ self.inputs.finix.nixosModules.openssh ];
    services.openssh.enable = true;
  };
}
