{
  plugins = {
    enabled = [ "noctalia/screen_recorder" "noctalia/kaomoji" "noctalia/bongocat" "noctalia/mpvpaper" "elijaharch/wl-screen-mirror" "alexander/screen-toolkit" "levi/warp" ];
  };
  plugin_settings = {
    "alexander/screen-toolkit" = {
      panel_placement = "attached";
      result_placement = "attached";
    };
    "elijaharch/wl-screen-mirror" = {
      controls_open_near_click = false;
    };
    "levi/warp" = {
      panel_open_near_click = false;
    };
    "noctalia/mpvpaper" = {
      video_directory = "/home/sunny/Pictures/walls/videos";
    };
  };
}
