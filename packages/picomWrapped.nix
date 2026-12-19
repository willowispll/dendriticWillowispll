{
  perSystem = { pkgs, ... }: {
    packages.picomWrapped =
      let
        picomConfig = pkgs.writeText "picom.conf" ''
          backend = "glx";
          blur-method = "dual_kawase";
          blur-strength = 2;
          unredir-if-possible = true;

          rules = (
            {
              match = "focused";
              opacity = 0.9;
              blur-background = true;
            },
            {
              match = "!focused";
              opacity = 0.9;
              blur-background = true;
            },
            {
              match = "name *?= 'youtube'|| name *?= 'AnimeLIB' || fullscreen";
              opacity = 1;
              blur-background = false;
            }
          );
        '';
      in
      pkgs.symlinkJoin {
        name = "picomWrapped";
        paths = [ pkgs.picom ];
        nativeBuildInputs = [ pkgs.makeBinaryWrapper ];

        postBuild = ''
          wrapProgram $out/bin/picom \
            --add-flags "--config=${picomConfig}"
        '';
      };
  };
}
