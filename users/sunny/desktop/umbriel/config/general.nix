{
  include = {
    files = [];
    optional = {
      files = [ "noctalia.toml" ];
    };
  };
  general = {
    autostart = [ "noctalia" ];
    show_cheatsheet = false;
    focus_on_activate = true;
    xwayland = true;
    xwayland_native_resolution = true;
    xwayland_xsettings = true;
  };
  events = {
    lid_close = "noctalia msg session lock-and-suspend";
  };
}
