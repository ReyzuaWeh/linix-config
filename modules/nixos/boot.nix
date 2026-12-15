{ config, lib, pkgs, inputs, ... }:
let
  cfg = config.my.nixos.boot;
in
{
  options.my.nixos.boot.enable = lib.mkEnableOption "bootloader and kernel modules";

  config = lib.mkIf cfg.enable {
    # GRUB (EFI) with os-prober so other OSes show up in the menu.
    boot.loader.efi.canTouchEfiVariables = true;
    boot.loader.timeout = 10;
    boot.loader.grub = {
      enable = true;
      device = "nodev";
      efiSupport = true;
      useOSProber = true;
      theme = "${inputs.honkai-railway-grub-theme.packages.${pkgs.system}.evernight-grub-theme}";
      splashImage = "${inputs.honkai-railway-grub-theme.packages.${pkgs.system}.evernight-grub-theme}/background.png";
    };

    # DroidCam (v4l2loopback) kernel modules.
    boot.extraModulePackages = with config.boot.kernelPackages; [ v4l2loopback ];
    boot.kernelModules = [ "v4l2loopback" ];
    boot.extraModprobeConfig = ''
      options v4l2loopback devices=1 video_nr=0 card_label="DroidCam" exclusive_caps=1
    '';
  };
}
