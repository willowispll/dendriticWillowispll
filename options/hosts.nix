{ lib, ... }: {
  options.flake.hosts = lib.mkOption {
    type = with lib.types; lazyAttrsOf (lazyAttrsOf (lazyAttrsOf deferredModule));
    default = { };
  };
}
