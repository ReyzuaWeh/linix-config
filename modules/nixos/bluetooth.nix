{ config, lib, ... }:
let
  cfg = config.my.nixos.bluetooth;
in
{
  options.my.nixos.bluetooth.enable = lib.mkEnableOption "Bluetooth support";

  config = lib.mkIf cfg.enable {
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = true;
      settings.General.Enable = "Source,Sink,Media,Socket";
    };

    # blueman provides the tray applet for pairing/managing devices.
    services.blueman.enable = true;
  };
}
