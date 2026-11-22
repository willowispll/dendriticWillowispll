{ self, ... }: {
  flake.hosts.ebrietas.programs.limine = {
    imports = [ self.inputs.finix.nixosModules.limine ];
    programs.limine = {
      enable = true;
      secureBoot.enable = true;
      maxGenerations = 5;
      extraEntries = ''
        /Windows
          protocol: efi
        path: uuid(6ba1fa90-8790-4657-9b4d-ba87e14ed096):/EFI/Microsoft/Boot/bootmgfw.efi
      '';
    };
  };
}
