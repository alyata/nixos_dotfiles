{ config, lib, pkgs, modulesPath, ... }: {

  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };
}
