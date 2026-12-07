{
  config,
  lib,
  pkgs,
  ...
}:
with lib; let
  cfg = config.modules.power;
  # Disable 3-minute watchdogs that can false-trigger when s2idle monotonic time drifts
  watchdogServices = [
    "systemd-logind"
    "bolt"
    "systemd-udevd"
    "systemd-journald"
    "systemd-timesyncd"
    "systemd-machined"
    "systemd-oomd"
  ];
in {
  options = {
    modules.power.enable = mkEnableOption "laptop power management";
  };

  config = mkIf cfg.enable {
    powerManagement = {
      enable = true;
      resumeCommands = ''
        ${pkgs.util-linux}/bin/rfkill unblock wlan
      '';
    };

    services.logind.settings.Login = {
      HandleLidSwitch = "suspend";
      HandleLidSwitchExternalPower = "suspend";
      HandleLidSwitchDocked = "ignore";
    };

    # Prevent ideapad_wlan / rtw89 from booting soft-blocked
    services.udev.extraRules = ''
      ACTION=="add", SUBSYSTEM=="rfkill", ATTR{type}=="wlan", ATTR{soft}="0"
    '';

    systemd.services =
      (lib.genAttrs watchdogServices (_: {
        serviceConfig.WatchdogSec = lib.mkForce 0;
      }))
      // {
        unblock-wlan = {
          description = "Ensure WLAN is not soft-blocked by rfkill";
          after = ["systemd-rfkill.service"];
          before = ["NetworkManager.service"];
          wantedBy = ["multi-user.target"];
          serviceConfig = {
            Type = "oneshot";
            ExecStart = "${pkgs.util-linux}/bin/rfkill unblock wlan";
          };
        };
      };
  };
}
