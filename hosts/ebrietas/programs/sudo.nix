{ self, ... }: {
  flake.hosts.ebrietas.programs.sudo = {
    imports = [ self.inputs.finix.nixosModules.sudo ];
    programs.sudo.enable = true;
  };
}
