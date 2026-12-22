{
  shell = {
    avatar_path = "/home/sunny/.face";
    clipboard_auto_paste = "off";
    clipboard_image_action_command = "satty -f -";
    password_style = "random";
    polkit_agent = true;
    settings_show_advanced = true;
    telemetry_enabled = false;
    animation = {
      enabled = false;
    };
    launcher = {
      app_grid = true;
      compact = true;
      default_view = "all";
      sort_by_usage = false;
    };
    panel = {
      clipboard_placement = "attached";
      launcher_placement = "attached";
      transparency_mode = "glass";
      polkit_placement = "attached";
    };
    screenshot = {
      directory = "~/Pictures/Screenshots";
      confirm_region = true;
      remember_last_region = true;
    };
    session = {
      actions = [
        {
          action = "lock";
          enabled = true;
          variant = "default";
        }
        {
          action = "logout";
          enabled = true;
          variant = "default";
        }
        {
          action = "lock_and_suspend";
          enabled = true;
          variant = "default";
        }
        {
          action = "command";
          command = "pkill noctalia && sleep 0.1 && noctalia";
          enabled = true;
          glyph = "noctalia";
          label = "Restart Noctalia";
          variant = "default";
        }
        {
          action = "reboot";
          enabled = true;
          variant = "default";
        }
        {
          action = "shutdown";
          enabled = true;
          variant = "default";
        }
      ];
    };
  };
}
