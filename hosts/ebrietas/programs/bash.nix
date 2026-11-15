{ self, ... }: {
  flake.hosts.ebrietas.programs.bash = {
    imports = [ self.inputs.finix.nixosModules.bash ];
    programs.bash.enable = true;
  };
}
