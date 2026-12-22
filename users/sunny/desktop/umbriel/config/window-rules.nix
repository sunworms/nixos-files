{
  window_rule = [
    {
      match = {
        app_id = "^org.gnome.Nautilus$";
        title = ".*Files?";
      };
      default_floating = true;
    }
    {
      match = {
        app_id = [ "^xdg_filechooser$" ];
      };
      default_floating = true;
      default_floating_size_px = {
        width = 1000;
        height = 750;
      };
    }
    {
      match = {
        title = "^Picture-in-Picture$";
      };
      default_floating = true;
      default_position = {
        x = 1000;
        y = 225;
        anchor = "top_left";
      };
      default_pinned = true;
    }
    {
      match = {
        title = "^Picture in picture$";
      };
      default_floating = true;
      default_position = {
        x = 1200;
        y = 225;
        anchor = "top_left";
      };
      default_pinned = true;
    }
    {
      match = {
        app_id = "^helium$";
        title = " • ";
      };
      default_floating = true;
      default_floating_size_px = {
        width = 200;
        height = 300;
      };
      default_position = {
        x = 1200;
        y = 225;
        anchor = "top_left";
      };
      default_pinned = true;
    }
    {
      match = {
        app_id = "^steam_app_[0-9]+$";
      };
      default_floating = false;
      default_fullscreen = true;
    }
    {
      match = {
        title = ".+?is sharing a window.$";
      };
      default_floating = true;
      default_position = {
        x = 10000;
        y = 10000;
        anchor = "top_left";
      };
    }
    {
      match = {
        app_id = [ "^dev.noctalia.Noctalia$" "^dev.noctalia.UmbrielSharePicker$" ];
      };
      default_floating = true;
      default_floating_size_px = {
        width = 1000;
        height = 750;
      };
    }
  ];
}
