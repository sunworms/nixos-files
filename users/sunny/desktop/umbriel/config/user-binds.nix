{
  keybinds = {
    "Mod+T" = {
      action = "spawn foot";
      repeat = false;
    };
    "Mod+A" = "spawn noctalia msg panel-toggle launcher";
    "Mod+V" = "spawn noctalia msg panel-toggle clipboard";
    "Mod+Escape" = "spawn noctalia msg panel-toggle session";
    "Mod+Shift+Slash" = "cheatsheet-open";
    "Mod+Space" = {
      action = "overview-toggle";
      repeat = false;
    };
    "Mod+Shift+Escape" = {
      action = "shortcuts-inhibit-toggle";
      allow_when_inhibited = true;
      repeat = false;
    };
    "Mod+Shift+P" = {
      action = "dpms-off";
      allow_when_locked = true;
    };
    "Ctrl+Alt+Delete" = "session-quit";
    "Mod+Q" = {
      action = "window-close";
      repeat = false;
    };
    XF86AudioRaiseVolume = {
      action = "spawn noctalia msg volume-up 5";
      allow_when_locked = true;
    };
    XF86AudioLowerVolume = {
      action = "spawn noctalia msg volume-down 5";
      allow_when_locked = true;
    };
    XF86AudioMute = {
      action = "spawn noctalia msg volume-mute";
      allow_when_locked = true;
      repeat = false;
    };
    XF86AudioMicMute = {
      action = "spawn noctalia msg mic-mute";
      allow_when_locked = true;
      repeat = false;
    };
    XF86AudioNext = {
      action = "spawn noctalia msg media next";
      allow_when_locked = true;
    };
    XF86AudioPlay = {
      action = "spawn noctalia msg media toggle";
      allow_when_locked = true;
      repeat = false;
    };
    XF86AudioPrev = {
      action = "spawn noctalia msg media previous";
      allow_when_locked = true;
    };
    XF86MonBrightnessUp = {
      action = "spawn noctalia msg brightness-up 5";
      allow_when_locked = true;
    };
    XF86MonBrightnessDown = {
      action = "spawn noctalia msg brightness-down 5";
      allow_when_locked = true;
    };
    XF86Calculator = "spawn noctalia msg panel-toggle control-center calendar";
    XF86Favorites = "spawn noctalia msg panel-toggle launcher /emo";
    XF86Launch5 = "spawn noctalia msg session lock";
    XF86Launch6 = "spawn noctalia msg window-switcher";
    XF86Tools = "spawn noctalia msg settings-toggle";
    XF86PowerOff = "spawn noctalia msg session lock-and-suspend";
    "Alt+Tab" = "spawn noctalia msg window-switcher hold";
    "Alt+Shift+Tab" = "spawn noctalia msg window-switcher hold reverse";
    "Mod+Tab" = "spawn noctalia msg window-switcher hold";
    "Mod+Shift+Tab" = "spawn noctalia msg window-switcher hold reverse";
    "Alt+grave" = "spawn noctalia msg window-switcher hold workspace";
    "Alt+Shift+grave" = "spawn noctalia msg window-switcher hold workspace reverse";
    "Mod+grave" = "spawn noctalia msg window-switcher hold workspace";
    "Mod+Shift+grave" = "spawn noctalia msg window-switcher hold workspace reverse";
    Print = "spawn noctalia msg screenshot-region";
    "Super+Shift+S" = "spawn noctalia msg screenshot-region";
    "Ctrl+Print" = "spawn noctalia msg screenshot-fullscreen all";
    "Ctrl+Super+Shift+S" = "spawn noctalia msg screenshot-fullscreen all";
    "Alt+Print" = "spawn noctalia msg screenshot-window";
    "Alt+Super+Shift+S" = "spawn noctalia msg screenshot-window";
    "Mod+Print" = "spawn sh -c \"wl-paste --type image | satty --fullscreen --filename -\"";
    "Ctrl+Alt+Super+Shift+S" = "spawn sh -c \"wl-paste --type image | satty --fullscreen --filename -\"";
  };
}
