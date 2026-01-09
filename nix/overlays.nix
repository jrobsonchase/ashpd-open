{
  inputs,
  lib,
  config,
  ...
}:
let
  inherit (lib) mkOption;
in
{
  options = {
    overlays = mkOption {
      default = [ ];
    };
  };
  config = {
    perSystem =
      { system, ... }:
      {
        _module.args.pkgs = import inputs.nixpkgs {
          inherit system;
          overlays = config.overlays;
          config = {
            allowUnfree = true;
          };
        };
      };
  };
}
