{ config, lib, pkgs, ... }:
let
  cfg = config.my.nixos.packages;
in
{
  options.my.nixos.packages.enable = lib.mkEnableOption "system-wide packages";

  config = lib.mkIf cfg.enable {
    fonts.packages = with pkgs; [
      nerd-fonts.jetbrains-mono
      nerd-fonts.symbols-only
    ];

    environment.systemPackages = with pkgs; [
      # Browsers / communication
      microsoft-edge
      brave
      teams-for-linux
      discord

      # Media
      obs-studio
      mpv

      # Data / dev infrastructure
      jq
      libpq
      postgresql
      pkg-config
      openssl
      openssl.dev
      gh

      # Desktop utilities
      slurp
      xwayland-satellite
      lazydocker
      fuzzel
      bemenu
      btop
      yazi
      wl-clipboard
      cliphist
      brightnessctl
      pamixer
      mako

      # Session / external-device helpers
      swaylock
      swayidle
      wlsunset
      bluetui
      impala
      networkmanagerapplet

      libreoffice
    ];
  };
}
