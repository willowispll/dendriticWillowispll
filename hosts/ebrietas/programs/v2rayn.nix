{ self, ... }: {
  flake.hosts.ebrietas.programs.v2rayn = {
    imports = [ self.inputs.finix-community-modules.nixosModules.v2rayn ];
    programs.v2rayn.enable = true;
  };
}
