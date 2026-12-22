{
  lockscreen = {
    transition = [];
  };
  lockscreen_widgets = {
    enabled = true;
    schema_version = 2;
    widget_order = [ "login-box" "logout" "shutdown" "reboot" "suspend" "media" "clock" "weather" "sysmon" ];
    grid = {
      cell_size = 16;
      major_interval = 4;
      visible = true;
    };
    widget = {
      clock = {
        box_height = 128.0;
        box_width = 208.0;
        cx = 823.0;
        cy = 578.5;
        output = "eDP-1";
        placement_height = 1000.0;
        placement_width = 1600.0;
        rotation = 0.0;
        type = "clock";
        settings = {
          center_text = true;
          clock_style = "digital";
          format = "{:%H:%M\\n%a, %b %d}";
        };
      };
      login-box = {
        box_height = 70.0;
        box_width = 400.0;
        cx = 823.0;
        cy = 806.0;
        output = "eDP-1";
        placement_height = 1000.0;
        placement_width = 1600.0;
        rotation = 0.0;
        type = "login_box";
        settings = {
          background_color = "surface_container";
          background_opacity = 1.0;
          background_radius = 12.0;
          center_password_text = false;
          input_opacity = 1.0;
          input_radius = 6.0;
          layout = "compact";
          show_caps_lock = true;
          show_keyboard_layout = true;
          show_login_button = true;
          show_media = true;
          show_media_controls = true;
          show_password_reveal = true;
          show_session_buttons = true;
          show_unlock_hint = true;
          show_weather = true;
        };
      };
      logout = {
        box_height = 48.0;
        box_width = 48.0;
        cx = 712.5;
        cy = 932.5;
        output = "eDP-1";
        placement_height = 1000.0;
        placement_width = 1600.0;
        rotation = 0.0;
        type = "button";
        settings = {
          background = true;
          command = "noctalia msg session logout";
          glyph = "logout";
          variant = "default";
        };
      };
      media = {
        box_height = 0.0;
        box_width = 0.0;
        cx = 823.0;
        cy = 290.5;
        output = "eDP-1";
        placement_height = 1000.0;
        placement_width = 1600.0;
        rotation = 0.0;
        type = "media_player";
      };
      reboot = {
        box_height = 48.0;
        box_width = 48.0;
        cx = 856.5;
        cy = 932.5;
        output = "eDP-1";
        placement_height = 1000.0;
        placement_width = 1600.0;
        rotation = 0.0;
        type = "button";
        settings = {
          background = true;
          command = "noctalia msg session reboot";
          glyph = "reboot";
          variant = "default";
        };
      };
      shutdown = {
        box_height = 48.0;
        box_width = 48.0;
        cx = 927.0;
        cy = 932.5;
        output = "eDP-1";
        placement_height = 1000.0;
        placement_width = 1600.0;
        rotation = 0.0;
        type = "button";
        settings = {
          background = true;
          command = "noctalia msg session shutdown";
          glyph = "shutdown";
          variant = "default";
        };
      };
      suspend = {
        box_height = 48.0;
        box_width = 48.0;
        cx = 784.5;
        cy = 932.5;
        output = "eDP-1";
        placement_height = 1000.0;
        placement_width = 1600.0;
        rotation = 0.0;
        type = "button";
        settings = {
          background = true;
          command = "noctalia msg session lock-and-suspend";
          glyph = "suspend";
          variant = "default";
        };
      };
      sysmon = {
        box_height = 0.0;
        box_width = 0.0;
        cx = 551.0;
        cy = 578.5;
        output = "eDP-1";
        placement_height = 1000.0;
        placement_width = 1600.0;
        rotation = 0.0;
        type = "sysmon";
        settings = {
          stat = "cpu_usage";
          stat2 = "ram_pct";
        };
      };
      weather = {
        box_height = 128.0;
        box_width = 208.0;
        cx = 1095.0;
        cy = 578.5;
        output = "eDP-1";
        placement_height = 1000.0;
        placement_width = 1600.0;
        rotation = 0.0;
        type = "weather";
        settings = {
          forecast_days = 2;
          show_forecast = true;
        };
      };
    };
  };
}
