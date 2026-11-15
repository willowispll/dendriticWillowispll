{
  flake.hosts.ebrietas.features.xdg = { pkgs, ... }: {
    xdg = {
      icons.enable = true;
      mime.enable = true;
      portal = {
        enable = true;
        portals = [
          pkgs.xdg-desktop-portal-gtk
          pkgs.xdg-desktop-portal-gnome
        ];
      };
    };
  };
}
