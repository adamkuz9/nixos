{
  pkgs,
  lib,
  config,
  ...
}:
with lib; let
  cfg = config.modules.dotnet;
  dotnet-combined = with pkgs.dotnetCorePackages;
    combinePackages [
      sdk_10_0
      sdk_9_0
    ];
in {
  options = {
    modules.dotnet.enable = mkEnableOption "dotnet";
  };

  config = mkIf (cfg.enable) {
    environment.systemPackages = [
      dotnet-combined
    ];

    environment.sessionVariables = {
      DOTNET_ROOT = "${dotnet-combined}/share/dotnet";
    };
  };
}
