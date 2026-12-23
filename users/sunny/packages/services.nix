{
  pkgs,
  lib,
  ...
}: {
  systemd.services = {
    rclone-gdrive = {
      description = "Mount Google Drive via rclone";
      after = ["network-online.target"];
      wants = ["network-online.target"];
      environment = {
        PATH = lib.mkForce null;
      };
      serviceConfig = {
        Type = "notify";

        ExecStartPre = ''
          /usr/bin/env mkdir -p %h/Documents/gdrive
        '';

        ExecStart = ''
          /usr/bin/env rclone mount gdrive: %h/Documents/gdrive --vfs-cache-mode writes
        '';

        ExecStop = ''
          /usr/bin/env fusermount3 -u %h/Documents/gdrive
        '';

        Restart = "on-failure";
        RestartSec = 5;
      };

      wantedBy = ["default.target"];
    };

    kanata = {
      description = "Start Kanata on login";
      wantedBy = ["default.target"];
      environment = {
        PATH = lib.mkForce null;
      };
      serviceConfig = {
        Type = "simple";
        ExecStart = "/usr/bin/env kanata --cfg %h/.config/kanata/config.kbd --no-wait";
        Restart = "on-failure";
        RestartSec = 5;
      };
    };
  };
}
