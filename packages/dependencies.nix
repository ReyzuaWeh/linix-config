{ pkgs, ... }: {
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.symbols-only
  ];
  environment.systemPackages = with pkgs; [
    microsoft-edge
    brave
    teams-for-linux

    jq

    obs-studio
    mpv

    libpq
    pkg-config
    postgresql
    slurp

    gh

    openssl
    openssl.dev
    pkg-config
    discord

    zed-editor

    libreoffice

    xwayland-satellite
    lazydocker
    fuzzel
    #manager
    btop
    bemenu
    yazi
    micro
    #mount services
    # udiskie
    #clipboard
    wl-clipboard
    cliphist
    #ss
    # grim
    # slurp
    #bright
    brightnessctl
    pamixer
    #notif
    mako
  ];
}
