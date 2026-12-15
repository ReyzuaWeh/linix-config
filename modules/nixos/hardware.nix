{ config, lib, ... }:
let
  cfg = config.my.nixos.hardware;
in
{
  options.my.nixos.hardware.enable = lib.mkEnableOption "hardware support services";

  config = lib.mkIf cfg.enable {
    # GPU / OpenGL / Vulkan.
    hardware.graphics.enable = true;

    # Battery + power management for laptops and peripherals.
    services.upower.enable = true;
    services.power-profiles-daemon.enable = true;

    # CPU thermal management (Intel/AMD laptops).
    services.thermald.enable = true;

    # Firmware updates (FWUPD). Runs on demand, no background cost.
    services.fwupd.enable = true;
  };
}
