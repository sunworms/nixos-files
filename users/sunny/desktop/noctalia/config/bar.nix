{
  bar = {
    order = [ "default" ];
    default = {
      background_opacity = 1.0;
      capsule = true;
      capsule_opacity = 1.0;
      capsule_radius = 6.0;
      center = [ "clock" ];
      end = [ "tray" "group:net" "group:sysmon" "group:osd" ];
      margin_edge = 0;
      margin_ends = 0;
      position = "top";
      radius = 0;
      radius_bottom_left = 8;
      radius_bottom_right = 8;
      scale = 1.0;
      shadow = true;
      start = [ "workspaces" "group:misc" "group:mpv" "media" ];
      thickness = 30;
      widget_spacing = 10;
      capsule_group = [
        {
          fill = "surface_container";
          id = "sysmon";
          members = [ "cpu" "ram" "temp" ];
          padding = 6.0;
        }
        {
          fill = "surface_container";
          id = "osd";
          members = [ "volume" "brightness" "battery" ];
          padding = 6.0;
        }
        {
          fill = "surface_container";
          id = "music";
          members = [ "media" "cat" "audio_visualizer" ];
          padding = 6.0;
        }
        {
          fill = "surface_container";
          id = "misc";
          members = [ "launcher" "wallpaper" "mpvpaper" ];
          padding = 6.0;
        }
        {
          fill = "surface_container";
          id = "net";
          members = [ "warp" "network" "bluetooth" ];
          padding = 6.0;
        }
        {
          fill = "surface_container";
          id = "mpv";
          members = [ "recorder" "widget" "mirror" ];
          padding = 6.0;
        }
      ];
    };
  };
}
