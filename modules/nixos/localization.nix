{ config, lib, ... }:
let
  cfg = config.my.nixos.localization;
in
{
  options.my.nixos.localization.enable = lib.mkEnableOption "timezone and locale";

  config = lib.mkIf cfg.enable {
    time.timeZone = "Asia/Jakarta";
    i18n.defaultLocale = "en_US.UTF-8";
  };
}
