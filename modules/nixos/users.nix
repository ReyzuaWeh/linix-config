{ config, lib, pkgs, ... }:
let
  cfg = config.my.nixos.users;
in
{
  options.my.nixos.users.enable = lib.mkEnableOption "user accounts";

  config = lib.mkIf cfg.enable {
    users.users.raj = {
      isNormalUser = true;
      description = "raj";
      extraGroups = [
        "networkmanager"
        "wheel"
        "docker"
      ];
      packages = with pkgs; [
        python3
        netbeans
        jdk25
        opencode
      ];
    };

    services.getty.autologinUser = null;
  };
}
