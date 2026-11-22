{ lib, ... }: {
  flake.options.willowispll = lib.mkOption {
    readOnly = true;
    type = lib.types.attrsOf lib.types.unspecified;
    default = {
      username = "willowispll";
      homedir = "/home/willowispll";
      locale = "en_US.UTF-8";
      timezone = "Europe/Moscow";
      theme = "catppuccin-mocha";
    };
  };
}
