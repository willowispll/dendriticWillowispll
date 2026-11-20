{
  flake.hosts.ebrietas.features.fonts = { pkgs, ... }: {
    fonts = {
      packages = [
        pkgs.noto-fonts
        pkgs.nerd-fonts.jetbrains-mono
        pkgs.noto-fonts-cjk-sans
      ];

      fontconfig = {
        enable = true;
        defaultFonts = {
          monospace = [ "JetBrainsMono Nerd Font" ];
          sansSerif = [ "Noto Sans" ];
          serif = [ "Noto Serif" ];
          emoji = [ "Noto Color Emoji" ];
        };
      };
    };
  };
}
