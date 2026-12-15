# Aggregates every system-level module. Order does not matter for the
# module system, but it is kept grouped by concern for readability.
{ ... }:
{
  imports = [
    ./nix-settings.nix
    ./boot.nix
    ./networking.nix
    ./bluetooth.nix
    ./hardware.nix
    ./audio.nix
    ./localization.nix
    ./desktop.nix
    ./services.nix
    ./shell.nix
    ./users.nix
    ./packages.nix
    ./docker.nix
    ./gaming.nix
    ./devops.nix
    ./home-manager.nix
  ];
}
