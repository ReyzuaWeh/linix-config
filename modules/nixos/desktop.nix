{ config, lib, pkgs, ... }:
let
  cfg = config.my.nixos.desktop;
in
{
  options.my.nixos.desktop.enable = lib.mkEnableOption "Wayland desktop (niri)";

  config = lib.mkIf cfg.enable {
    # X11 bits that some apps still need.
    services.xserver.enable = true;
    services.xserver.xkb = {
      layout = "us";
      variant = "";
    };

    # Keep the old display managers off in favour of greetd + niri.
    services.displayManager.sddm.enable = false;
    services.displayManager.gdm.enable = false;
    services.xserver.displayManager.lightdm.enable = false;
    services.desktopManager.cosmic.enable = false;

    services.greetd = {
      enable = true;
      settings.default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd niri-session";
        user = "greeter";
      };
    };

    # Window manager stack.
    programs.niri.enable = true;
    programs.xwayland.enable = true;
    programs.foot.enable = true;
    programs.waybar.enable = true;
    services.gvfs.enable = true;

    # Touchpad behaviour shared with niri's own libinput settings.
    services.libinput = {
      enable = true;
      touchpad = {
        tapping = true;
        naturalScrolling = true;
        disableWhileTyping = true;
        scrollMethod = "edge";
      };
    };

    # Portals (screencast, file chooser, ...).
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
      config.common.default = "gtk";
    };

    environment.sessionVariables = {
      XDG_CURRENT_DESKTOP = "sway";
      XDG_SESSION_TYPE = "wayland";
      GSK_RENDERER = "ngl";
      NIXOS_OZONE_WL = "1";
    };

    programs.foot.settings.main.font = "JetBrainsMono Nerd Font:size=10,Symbols Nerd Font Mono:size=10";

    environment.etc."niri/config.kdl".source = ./niri/config.kdl;

    # Let swaylock authenticate against PAM.
    security.pam.services.swaylock = { };
  };
}
