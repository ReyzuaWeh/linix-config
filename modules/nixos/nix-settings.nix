{ config, lib, ... }:
let
  cfg = config.my.nixos.nix-settings;
in
{
  options.my.nixos.nix-settings.enable = lib.mkEnableOption "Nix daemon settings";

  config = lib.mkIf cfg.enable {
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
    nixpkgs.config.allowUnfree = true;

    # Release the system was first installed with. Do not change casually.
    system.stateVersion = "25.11";
  };
}
