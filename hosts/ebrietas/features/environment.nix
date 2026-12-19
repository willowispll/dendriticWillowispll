{ self, inputs, ... }: {
  flake.hosts.ebrietas.features.environment = { pkgs, ... }: {
    environment.systemPackages = [
      self.packages.${pkgs.stdenv.hostPlatform.system}.fastfetchWrapped
      self.packages.${pkgs.stdenv.hostPlatform.system}.fuzzelWrapped
      self.packages.${pkgs.stdenv.hostPlatform.system}.gitMinimalWrapped
      self.packages.${pkgs.stdenv.hostPlatform.system}.gramWrapped
      self.packages.${pkgs.stdenv.hostPlatform.system}.kittyWrapped

      pkgs.nh
      pkgs.nil
      inputs.helium.packages.${pkgs.stdenv.hostPlatform.system}.helium
      pkgs.xdg-utils
      pkgs.ncpamixer
      pkgs.steam
      pkgs.heroic
      pkgs.wbg
      pkgs.adwaita-icon-theme
      pkgs.discord-development
      pkgs.bluejay
      pkgs.nautilus
    ];
  };
}
