{
  perSystem = { pkgs, ... }: {
    packages.fastfetchWrapped =
      let
        fastfetchConfig = (pkgs.formats.json { }).generate "config.jsonc" {
          display.separator = "  ";

          logo = {
            padding = {
              left = 4;
              top = 1;
            };
            type = "small";
          };

          modules = [
            "title"

            {
              type = "os";
              key = "os     ";
              format = "{pretty-name}";
              keyColor = "33";
            }

            {
              type = "kernel";
              key = "kernel ";
              keyColor = "33";
            }

            {
              type = "cpu";
              format = "{1} ({8})";
              temp = true;
              key = "cpu    ";
              keyColor = "33";
            }

            {
              type = "gpu";
              format = "{2} ({4})";
              temp = true;
              key = "gpu    ";
              keyColor = "33";
            }

            {
              type = "memory";
              format = "";
              key = "mem    ";
              keyColor = "33";
            }

            {
              type = "packages";
              format = "";
              key = "pkgs   ";
              keyColor = "33";
            }

            {
              type = "uptime";
              format = "{2}h {3}m";
              key = "uptime ";
              keyColor = "33";
            }

            {
              type = "command";
              key = "OSage  ";
              keyColor = "33";
              text = ''
                machine_id_created=$(stat -c '%Y' /etc/machine-id 2>/dev/null)
                if [ -n "$machine_id_created" ] && [ "$machine_id_created" -ge 0 ] 2>/dev/null; then
                  echo $((($(date +%s) - machine_id_created) / 86400)) days
                else
                  echo unknown
                fi
              '';
            }
          ];
        };
      in
      pkgs.symlinkJoin {
        name = "fastfetchWrapped";
        paths = [ pkgs.fastfetch ];
        nativeBuildInputs = [ pkgs.makeBinaryWrapper ];

        postBuild = ''
          wrapProgram $out/bin/fastfetch \
            --add-flags "-c ${fastfetchConfig}"
        '';
      };
  };
}
