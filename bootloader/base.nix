{ config, ... }:

{
  # Bootloader.
  # boot.loader.systemd-boot = {
  # 	enable = true;
  # };
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.timeout = 10;
  boot.extraModulePackages = with config.boot.kernelPackages; [ v4l2loopback ];
  boot.kernelModules = [ "v4l2loopback" ];
  boot.extraModprobeConfig = ''
    options v4l2loopback devices=1 video_nr=0 card_label="DroidCam" exclusive_caps=1
  '';
}
