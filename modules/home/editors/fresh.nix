{ config, lib, pkgs, ... }:
let
  cfg = config.my.home.editors.fresh;
in
{
  options.my.home.editors.fresh.enable = lib.mkEnableOption "Fresh (Rust, non-modal TUI editor)";

  config = lib.mkIf cfg.enable {
    home.packages = [ pkgs.fresh-editor ];
  };
}
