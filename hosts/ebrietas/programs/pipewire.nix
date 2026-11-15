{ self, ... }: {
  flake.hosts.ebrietas.programs.pipewire = {
    imports = [ self.inputs.finix.nixosModules.pipewire ];
    programs.pipewire.enable = true;
  };
}
