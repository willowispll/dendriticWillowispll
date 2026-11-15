{ self, ... }: {
  flake.hosts.ebrietas.services.getty = {
    imports = [ self.inputs.finix.nixosModules.getty ];
    services.getty = {
      enable = true;

      ttys = [
        "tty1"
        "tty2"
      ];
    };
  };
}
