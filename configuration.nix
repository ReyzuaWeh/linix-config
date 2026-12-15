# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).
{
  pkgs,
  config,
  ...
}:
{
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  hardware.graphics.enable = true;
  services.greetd = {
    enable = true;
    settings.default_session = {
      command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd niri-session";
      user = "greeter";
    };
  };
  services.cron.enable = true;
  networking.firewall = {
    enable = true;
  };
  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gnome
      pkgs.xdg-desktop-portal-gtk
    ];
    config.niri = {
      default = [
        "gnome"
        "gtk"
      ];
      "org.freedesktop.impl.portal.FileChooser" = [ "gtk" ];
      "org.freedesktop.impl.portal.ScreenCast" = [ "gnome" ];
    };
  };
  # xdg.portal.config.common."org.freedesktop.impl.portal.ScreenCast" = "wlr";
  xdg.portal.config.common.default = "gtk";
  networking.hostName = "linix-os"; # Define your hostname.
  networking.hosts = {
    "127.0.0.1" = [ "app.local" ];
  };
  environment.sessionVariables = {
    XDG_CURRENT_DESKTOP = "sway";
    XDG_SESSION_TYPE = "wayland";
    GSK_RENDERER = "ngl";
    NIXOS_OZONE_WL = "1";
  };
  networking.firewall.allowedTCPPorts = [
    5002
    4747
    80
    443
    8000
  ];
  networking.firewall.trustedInterfaces = [ "docker0" ];
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
  imports = [
    ./hardware-configuration.nix
    ./bootloader/base.nix
    ./bootloader/grub.nix
    ./develop-tools/git.nix
    ./develop-tools/neovim.nix
    ./develop-tools/vscode.nix
    ./develop-tools/docker.nix
    # ./develop-tools/devops/nomad.nix
    ./packages/dependencies.nix
    ./desktop/niri.nix
  ];
  programs.droidcam.enable = true;
  boot.extraModulePackages = [ config.boot.kernelPackages.v4l2loopback ];
  boot.kernelModules = [ "v4l2loopback" ];

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";
    users.raj = import ./users/raj/home.nix;
  };
  programs.foot.settings = {
    main = {
      font = "JetBrainsMono Nerd Font:size=10,Symbols Nerd Font Mono:size=10";
    };
  };
  programs.steam = {
    enable = true;
  };
  programs.bash.enable = true;
  programs.bash.interactiveShellInit = ''
    export PROMPT_DIRTRIM=1
    export PS1="\[\e[1;32m\][\w]\$ \[\e[0m\]"  
  '';

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;
  services.blueman.enable = true;
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;
  hardware.bluetooth.settings = {
    General = {
      Enable = "Source,Sink,Media,Socket";
    };
  };

  # Set your time zone.
  time.timeZone = "Asia/Jakarta";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  # Enable the X11 windowing system.
  services.xserver.enable = true;
  services.displayManager.sddm.enable = false;
  services.getty.autologinUser = null;

  # Enable the GNOME Desktop Environment.
  services.displayManager.gdm.enable = false;
  services.xserver.displayManager.lightdm.enable = false;
  services.desktopManager.cosmic.enable = false;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;
  services.udisks2.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.libinput = {
    enable = true;
    touchpad = {
      tapping = true;
      naturalScrolling = true;
      disableWhileTyping = true;
      scrollMethod = "edge";
    };
  };
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };
  security.polkit.enable = true;

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.raj = {
    isNormalUser = true;
    description = "raj";
    extraGroups = [
      "networkmanager"
      "wheel"
      "docker"
    ];
    packages = with pkgs; [
      #  thunderbird
      python3
      netbeans
      jdk25
      opencode
    ];
  };
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };
}
