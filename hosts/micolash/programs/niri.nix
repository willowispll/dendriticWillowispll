{ self, inputs, ... }: {
  flake.hosts.micolash.programs.niri = { pkgs, ... }: {
    imports = [ inputs.finix.nixosModules.niri ];
    programs.niri = {
      enable = true;
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.niriWrapped;
    };
  };
}
