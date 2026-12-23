{assets}: {
  widget = {
    audio_visualizer = {
      centered = false;
      color_2 = "secondary";
    };
    brightness = {
      show_label = false;
    };
    cat = {
      audio_spectrum = true;
      tappy_mode = true;
      type = "noctalia/bongocat:cat";
      use_mpris_filter = true;
    };
    clock = {
      format = "{:%a, %d %b %Y, %H:%M}";
      tooltip_format = "{:%a, %d %b %Y, %H:%M:%S}";
      vertical_format = "{:%d\\n%m\\n%y\\n-\\n%H\\n%M}";
    };
    cpu = {
      show_value = false;
      type = "sysmon";
      visualization = "gauge";
    };
    launcher = {
      custom_image = "${assets}/NixOS.svg";
      custom_image_colorize = true;
      glyph = "gender-transgender";
    };
    media = {
      album_art_only = false;
      max_length = 150;
      title_scroll = "none";
    };
    mirror = {
      type = "elijaharch/wl-screen-mirror:mirror";
    };
    mpvpaper = {
      type = "noctalia/mpvpaper:mpvpaper";
    };
    network = {
      show_label = false;
    };
    ram = {
      show_value = false;
      stat = "ram_used";
      type = "sysmon";
      visualization = "gauge";
    };
    recorder = {
      type = "noctalia/screen_recorder:recorder";
    };
    taskbar = {
      capsule = true;
      group_by_workspace = true;
      hide_empty_workspaces = true;
    };
    temp = {
      show_value = false;
      stat = "cpu_temp";
      type = "sysmon";
      visualization = "gauge";
    };
    volume = {
      show_label = false;
    };
    warp = {
      type = "levi/warp:warp";
    };
    widget = {
      type = "alexander/screen-toolkit:widget";
    };
    workspaces = {
      hide_when_empty = true;
      show_labels = false;
    };
  };
}
