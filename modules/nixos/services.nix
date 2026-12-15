{ config, lib, ... }:
let
  cfg = config.my.nixos.services;
in
{
  options.my.nixos.services.enable = lib.mkEnableOption "common system services";

  config = lib.mkIf cfg.enable {
    services.cron.enable = true;
    services.printing.enable = true;
    services.udisks2.enable = true;
    security.polkit.enable = true;

    # Phone-as-webcam support (pairs with the v4l2loopback module in boot.nix).
    programs.droidcam.enable = true;
  };
}
