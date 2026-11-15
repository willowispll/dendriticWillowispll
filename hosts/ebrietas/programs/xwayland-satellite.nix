{ self, ... }: {
  flake.hosts.ebrietas.programs.xwayland-satellite = {
    imports = [ self.inputs.finix.nixosModules.xwayland-satellite ];
    programs.xwayland-satellite.enable = true;
  };
}
