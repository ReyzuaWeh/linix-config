{ config, lib, ... }:
let
  cfg = config.my.home.git;
in
{
  options.my.home.git.enable = lib.mkEnableOption "Git";

  config = lib.mkIf cfg.enable {
    programs.git = {
      enable = true;
      settings = {
        user = {
          name = "ReyzuaWeh";
          email = "ginanjar.alfarizi07@gmail.com";
        };
        init.defaultBranch = "main";
        core.editor = "nano";
      };
    };

    programs.lazygit = {
      enable = true;
      settings.customCommands = [
        {
          key = "C";
          command = "oco --commit";
          context = "files";
        }
      ];
    };
  };
}
