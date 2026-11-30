{ self, ... }: {
  flake.hosts.ebrietas.programs.niri = { pkgs, ... }: {
    imports = [ self.inputs.finix.nixosModules.niri ];
    programs.niri = {
      enable = true;
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.niriWrapped;
    };
  };
}
