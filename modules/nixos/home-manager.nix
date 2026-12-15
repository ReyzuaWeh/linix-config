{ config, lib, ... }:
let
  cfg = config.my.nixos.home-manager;
in
{
  options.my.nixos.home-manager.enable = lib.mkEnableOption "Home Manager as a NixOS module";

  config = lib.mkIf cfg.enable {
    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      backupFileExtension = "backup";
      users.raj = import ../../home/raj.nix;
    };
  };
}
