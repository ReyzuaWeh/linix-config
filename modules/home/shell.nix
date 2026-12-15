{ config, lib, ... }:
let
  cfg = config.my.home.shell;
in
{
  options.my.home.shell.enable = lib.mkEnableOption "user shell environment";

  config = lib.mkIf cfg.enable {
    home.sessionVariables.XDG_CONFIG_HOME = "${config.home.homeDirectory}/.config";
  };
}
