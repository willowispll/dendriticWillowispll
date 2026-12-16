{ self, ... }: {
  flake.hosts.micolash.features.environment = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      self.packages.${pkgs.stdenv.hostPlatform.system}.fuzzelWrapped
      self.packages.${pkgs.stdenv.hostPlatform.system}.gitMinimalWrapped
      self.packages.${pkgs.stdenv.hostPlatform.system}.gramWrapped
      self.packages.${pkgs.stdenv.hostPlatform.system}.kittyWrapped

      handlr-regex
      concord-tui
      self.inputs.helium.packages.${pkgs.stdenv.hostPlatform.system}.helium
      ncpamixer
      wbg

      nh
      nil
      btop
      nix-tree
      nerdfetch
    ];
  };
}
