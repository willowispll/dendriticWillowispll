{ self, ... }: {
  flake.hosts.ebrietas.programs.niri = {
    imports = [ self.inputs.finix.nixosModules.niri ];
    programs.niri.enable = true;
  };
}
