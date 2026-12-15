{ config, lib, pkgs, ... }:
let
  cfg = config.my.home.editors;
in
{
  imports = [
    ./zed.nix
    ./fresh.nix
    ./vscode.nix
  ];

  options.my.home.editors.enable = lib.mkEnableOption "shared development editor toolchain (language servers, formatters, runtimes)";

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      # Runtimes
      nodejs
      yarn

      # TypeScript / JavaScript / React
      typescript
      typescript-language-server

      # Vue
      vue-language-server

      # Astro
      astro-language-server

      # Nix (Zed uses its bundled nix extension; Fresh uses nixd)
      nil
      nixd
      nixfmt

      # Lua / Bash
      lua-language-server
      bash-language-server

      # TOML
      taplo

      # Git workflow
      opencommit

      # Search
      ripgrep
    ];
  };
}
