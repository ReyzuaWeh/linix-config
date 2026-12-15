{ config, lib, ... }:
let
  cfg = config.my.nixos.devops;
in
{
  options.my.nixos.devops.enable = lib.mkEnableOption "local DevOps tooling";

  config = lib.mkIf cfg.enable {
    services.nomad = {
      enable = true;
      enableDocker = true;
    };
  };
}
