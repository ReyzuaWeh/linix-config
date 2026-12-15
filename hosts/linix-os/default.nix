# Host aggregator: only machine-specific bits and the list of enabled modules.
{ ... }:
{
  imports = [
    ./hardware-configuration.nix
    ../../modules/nixos
  ];

  my.nixos = {
    nix-settings.enable = true;
    boot.enable = true;
    networking.enable = true;
    bluetooth.enable = true;
    hardware.enable = true;
    audio.enable = true;
    localization.enable = true;
    desktop.enable = true;
    services.enable = true;
    shell.enable = true;
    users.enable = true;
    packages.enable = true;
    docker.enable = true;
    gaming.enable = true;
    devops.enable = false;
    home-manager.enable = true;
  };
}
