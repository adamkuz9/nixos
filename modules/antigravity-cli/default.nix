{
  pkgs,
  lib,
  config,
  ...
}:
with lib; let
  cfg = config.modules.antigravity-cli;
in {
  options = {
    modules.antigravity-cli.enable = mkEnableOption "antigravity-cli";
  };

  config = mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      antigravity-cli
    ];
  };
}
