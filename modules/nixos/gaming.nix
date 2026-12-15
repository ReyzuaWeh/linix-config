{ config, lib, ... }:
let
  cfg = config.my.nixos.gaming;
in
{
  options.my.nixos.gaming.enable = lib.mkEnableOption "gaming support";

  config = lib.mkIf cfg.enable {
    programs.steam.enable = true;
  };
}
