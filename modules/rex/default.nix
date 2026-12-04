{ config, lib, pkgs, ... }:

with lib;
let
  cfg = config.modules.rex;
in
{
  options.modules.rex = {
    enable = mkEnableOption "Rex terminal";
  };

  config = mkIf cfg.enable {
    home = {
      xdg.configFile."rex/init.lua".source = ./init.lua;
      xdg.configFile."rex/dracula.theme".source = ./dracula.theme;
      home.packages = [ pkgs.my.Rex ];
    };
  };
}
