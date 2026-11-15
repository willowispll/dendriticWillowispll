{ self, ... }: {
  flake.hosts.ebrietas.programs.wireplumber = {
    imports = [ self.inputs.finix.nixosModules.wireplumber ];
    programs.wireplumber.enable = true;
  };
}
