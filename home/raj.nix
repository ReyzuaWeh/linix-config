# Home Manager entry point for user "raj".
{ config, ... }:
{
  imports = [ ../modules/home ];

  home.stateVersion = "26.05";

  my.home = {
    shell.enable = true;
    git.enable = true;
    desktop-apps.enable = true;

    editors = {
      enable = true;
      zed.enable = true;
      fresh.enable = true;
      vscode.enable = false;
    };
  };
}
