{ self, ... }: {
  flake.hosts.ebrietas.programs.amnezia-vpn = {
    imports = [ self.inputs.finix-community-modules.nixosModules.amnezia-vpn ];
    programs.amnezia-vpn.enable = true;
  };
}
