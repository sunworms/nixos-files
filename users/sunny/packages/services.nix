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
  };
}
