{ inputs, ... }: {
  flake.hosts.ebrietas.services.ly = {
    imports = [ inputs.finix.nixosModules.ly ];
    services.ly.enable = true;
  };
}
