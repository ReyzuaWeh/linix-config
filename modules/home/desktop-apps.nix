{ config, lib, ... }:
let
  cfg = config.my.home.desktop-apps;
in
{
  options.my.home.desktop-apps.enable = lib.mkEnableOption "user desktop applications and XDG directories";

  config = lib.mkIf cfg.enable {
    xdg.enable = true;
    xdg.userDirs = {
      enable = true;
      createDirectories = true;
    };
  };
}
