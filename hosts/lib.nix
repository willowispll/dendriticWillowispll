{
  lib,
  inputs,
  ...
}:
{
  options.flake = {
    hosts = lib.mkOption {
      type = with lib.types; lazyAttrsOf (lazyAttrsOf (lazyAttrsOf deferredModule));
      default = { };
    };
    lib = lib.mkOption {
      type = lib.types.attrsOf lib.types.raw;
      default = { };
    };
  };

  config.flake.lib = {
    mkSystem =
      {
        modules,
        configuration ? { },
        finix,
      }:
      (
        if finix then
          inputs.finix.lib.finixSystem {
            inherit (inputs.nixpkgs) lib;
            modules = modules;
          }
        else
          inputs.nixpkgs.lib.nixosSystem {
            modules = modules;
          }
      )
      // configuration;
  };
}
