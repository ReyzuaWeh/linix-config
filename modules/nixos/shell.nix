{ config, lib, ... }:
let
  cfg = config.my.nixos.shell;
in
{
  options.my.nixos.shell.enable = lib.mkEnableOption "system shell and direnv";

  config = lib.mkIf cfg.enable {
    programs.bash.enable = true;
    programs.bash.interactiveShellInit = ''
      export PROMPT_DIRTRIM=1
      export PS1="\[\e[1;32m\][\w]\$ \[\e[0m\]"
    '';

    programs.direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
  };
}
