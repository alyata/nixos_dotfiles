{ config, lib, pkgs, modulesPath, ... }: {

  # Enable the X11 windowing system, and swap caps with escape.
  services.xserver = {
    enable = true;
    xkb = {
      layout  = "gb";
      variant = "";
      options = "caps:swapescape";
    };
  };

  # Enable the GNOME Desktop Environment.
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;
}
