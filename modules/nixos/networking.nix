{ config, lib, ... }:
let
  cfg = config.my.nixos.networking;
in
{
  options.my.nixos.networking.enable = lib.mkEnableOption "networking and firewall";

  config = lib.mkIf cfg.enable {
    networking.hostName = "linix-os";
    networking.hosts = {
      "127.0.0.1" = [ "app.local" ];
    };

    # NetworkManager keeps Wi-Fi / Ethernet / VPN switching painless.
    networking.networkmanager.enable = true;

    networking.firewall = {
      enable = true;
      allowedTCPPorts = [
        5002
        4747
        80
        443
        8000
      ];
      trustedInterfaces = [ "docker0" ];
    };

    # Enable the OpenSSH daemon if you ever need remote access.
    # services.openssh.enable = true;
  };
}
