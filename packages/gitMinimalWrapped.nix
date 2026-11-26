{
  perSystem = { pkgs, ... }: {
    packages.gitMinimalWrapped =
      let
        gitConfig = (pkgs.formats.ini { }).generate "git.conf" {
          core = {
            fileMode = false;
          };

          user = {
            name = "willowispll";
            email = "code@willowispll.dev";
          };
        };
      in
      pkgs.symlinkJoin {
        name = "gitMinimalWrapped";
        paths = [ pkgs.gitMinimal ];
        nativeBuildInputs = [ pkgs.makeBinaryWrapper ];

        postBuild = ''
          wrapProgram $out/bin/git \
            --set GIT_CONFIG_GLOBAL "${gitConfig}"
        '';
      };
  };
}
