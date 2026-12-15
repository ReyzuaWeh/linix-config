{ config, lib, ... }:
let
  cfg = config.my.nixos.docker;
in
{
  options.my.nixos.docker.enable = lib.mkEnableOption "Docker";

  config = lib.mkIf cfg.enable {
    virtualisation.docker.enable = true;
  };
}
