{ inputs, ... }: {
  flake.hosts.ebrietas.services.bluetooth = {
    imports = [ inputs.finix.nixosModules.bluetooth ];
    services.bluetooth.enable = true;
  };
}
