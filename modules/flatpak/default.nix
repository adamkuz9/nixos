{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:
with lib; let
  cfg = config.modules.flatpak;
in {
  options = {
    modules.flatpak.enable = mkEnableOption "flatpak";
  };

  imports = [
    inputs.nix-flatpak.nixosModules.nix-flatpak
  ];

  config = mkIf cfg.enable {
    services.flatpak = {
      enable = true;
      update = {
        onActivation = false;
        auto = {
          enable = true;
          onCalendar = "weekly";
        };
      };
    };

    systemd.services.flatpak-managed-install = {
      after = ["network-online.target"];
      wants = ["network-online.target"];
    };
  };
}
