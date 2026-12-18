{
  pkgs,
  lib,
  config,
  ...
}:
with lib; let
  cfg = config.modules.copilot-cli;
in {
  options = {
    modules.copilot-cli.enable = mkEnableOption "copilot-cli";
  };

  config = mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      github-copilot-cli
    ];
  };
}
