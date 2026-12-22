{pkgs, ...}: {
  services.displayManager.ly.enable = true;

  programs.umbriel.enable = true;

  xdg.portal.extraPortals = [
    pkgs.xdg-desktop-portal-termfilechooser
  ];

  services.speechd.enable = false;
}
