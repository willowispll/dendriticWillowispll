{ inputs, lib, ... }: {
  options.flake.willowispll = lib.mkOption {
    readOnly = true;
    default = { };

    type = lib.types.submodule {
      options = {
        username = lib.mkOption {
          type = lib.types.str;
          default = "willowispll";
        };

        email = lib.mkOption {
          type = lib.types.str;
          default = "code@willowispll.dev";
        };

        homedir = lib.mkOption {
          type = lib.types.str;
          default = "/home/willowispll";
        };

        locale = lib.mkOption {
          type = lib.types.str;
          default = "en_US.UTF-8";
        };

        timezone = lib.mkOption {
          type = lib.types.str;
          default = "Europe/Moscow";
        };

        theme-palette = lib.mkOption {
          type = lib.types.attrsOf lib.types.str;
          default = inputs.basix.schemeData.base16."catppuccin-mocha".palette;
        };

        font-monospace = lib.mkOption {
          type = lib.types.str;
          default = "JetBrainsMono Nerd Font";
        };
      };
    };
  };
}
