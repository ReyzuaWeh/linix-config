{ config, lib, pkgs, ... }:
let
  cfg = config.my.home.editors.vscode;
in
{
  options.my.home.editors.vscode.enable = lib.mkEnableOption "Visual Studio Code (kept for optional use)";

  config = lib.mkIf cfg.enable {
    programs.vscode = {
      enable = true;

      profiles.default = {
        extensions =
          (with pkgs.vscode-extensions; [
            # Astro / Vue
            astro-build.astro-vscode
            vue.volar

            # Python & Java
            ms-python.python
            ms-python.vscode-pylance
            vscjava.vscode-java-pack

            # Web & styling
            bradlc.vscode-tailwindcss
            samuelcolvin.jinjahtml

            # Tools & git
            adpyke.codesnap
            github.vscode-pull-request-github

            # Nix
            jnoortheen.nix-ide
          ])
          ++ (with pkgs.vscode-marketplace; [ danieledep.vscode-alpinejs-toolkit ]);

        userSettings = {
          "[nix]" = {
            "editor.defaultFormatter" = "jnoortheen.nix-ide";
            "editor.formatOnSave" = true;
          };
          "nix.enableLanguageServer" = true;
          "nix.serverPath" = "nixd";
          "nix.serverSettings" = {
            nixd.formatting.command = [ "nixfmt" ];
            nixd.options.nixos.expr = "(builtins.getFlake \"/etc/nixos\").nixosConfigurations.linix-os.options";
          };
        };
      };
    };
  };
}
