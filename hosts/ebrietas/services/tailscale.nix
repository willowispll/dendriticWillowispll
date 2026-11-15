{ self, ... }: {
  flake.hosts.ebrietas.services.tailscale = {
    imports = [ self.inputs.finix-community-modules.nixosModules.tailscale ];
    services.tailscale.enable = true;
  };
}
