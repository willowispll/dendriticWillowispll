{ self, ... }: {
  perSystem = { pkgs, ... }: {
    packages.fuzzelWrapped =
      let
        fuzzelConfig = (pkgs.formats.ini { }).generate "fuzzel.ini" {
          main = {
            width = 30;
            font = "${self.willowispll.font-monospace}:size=12";
            prompt = "> ";
            terminal = "kitty";
            fuzzy = "yes";
          };

          colors = {
            background = "${self.willowispll.theme-palette.base00}dd";
            text = "${self.willowispll.theme-palette.base05}ff";
            prompt = "${self.willowispll.theme-palette.base04}ff";
            placeholder = "${self.willowispll.theme-palette.base03}ff";
            input = "${self.willowispll.theme-palette.base05}ff";
            match = "${self.willowispll.theme-palette.base0D}ff";
            selection = "${self.willowispll.theme-palette.base02}ff";
            selection-text = "${self.willowispll.theme-palette.base05}ff";
            selection-match = "${self.willowispll.theme-palette.base0D}ff";
            counter = "${self.willowispll.theme-palette.base03}ff";
            border = "${self.willowispll.theme-palette.base0D}ff";
          };

          border = {
            width = 2;
            radius = 0;
          };
        };
      in
      pkgs.symlinkJoin {
        name = "fuzzelWrapped";
        paths = [ pkgs.fuzzel ];
        nativeBuildInputs = [ pkgs.makeBinaryWrapper ];

        postBuild = ''
          wrapProgram $out/bin/fuzzel \
            --add-flags "--config=${fuzzelConfig}"
        '';
      };
  };
}
