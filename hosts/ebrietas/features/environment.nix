{
  flake.hosts.ebrietas.features.environment = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      gitMinimal
      discord
      nh
      nil
      firefox
      xdg-utils
      ncpamixer
      steam
      nerdfetch
      gram
      helix
      wbg
      fuzzel
      kitty
      adwaita-icon-theme
    ];
  };
}
