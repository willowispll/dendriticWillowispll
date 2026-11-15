{ self, ... }: {
  flake.hosts.ebrietas.services.sysklogd = {
    imports = [ self.inputs.finix.nixosModules.sysklogd ];
    services.sysklogd.enable = true;
  };
}
