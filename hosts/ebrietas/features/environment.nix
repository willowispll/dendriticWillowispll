{ self, ... }: {
  flake.hosts.ebrietas.features.environment = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      self.packages.${stdenv.hostPlatform.system}.gitMinimalWrapped
      nh
      nil
      self.inputs.helium.packages.${stdenv.hostPlatform.system}.helium
      xdg-utils
      ncpamixer
      steam
      nerdfetch
      self.packages.${stdenv.hostPlatform.system}.gramWrapped
      wbg
      self.packages.${stdenv.hostPlatform.system}.fuzzelWrapped
      kitty
      adwaita-icon-theme
      concord-tui
    ];
  };
}
