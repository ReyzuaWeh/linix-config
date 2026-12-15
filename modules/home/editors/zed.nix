{ config, lib, pkgs, ... }:
let
  cfg = config.my.home.editors.zed;
in
{
  options.my.home.editors.zed.enable = lib.mkEnableOption "Zed editor";

  config = lib.mkIf cfg.enable {
    programs.zed-editor = {
      enable = true;
      defaultEditor = true;

      # Language support lives in extensions; TS/JS/React are built in.
      # - nix   : Nix language support (nil / nixd)
      # - vue   : Vue (Volar)
      # - astro : Astro
      extensions = [
        "nix"
        "vue"
        "astro"
        "toml"
        "dockerfile"
        "editorconfig"
        "tailwindcss"
      ];

      # Make the nix language server discoverable from Zed's wrapper.
      extraPackages = with pkgs; [ nil ];

      userSettings = {
        theme = "One Dark";
        buffer_font_family = "JetBrainsMono Nerd Font";
        buffer_font_size = 14.0;
        ui_font_size = 16.0;
        format_on_save = true;
        autosave.after_delay.milliseconds = 1000;
        languages.Nix = {
          format_on_save = true;
          language_servers = [ "nil" ];
        };
      };
    };
  };
}
