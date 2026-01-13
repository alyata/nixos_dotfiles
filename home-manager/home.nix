{ lib, config, pkgs, inputs, ... }: {

  imports = [
    ./hyprland/main.nix
  ];

  home.username = "alyta";
  home.homeDirectory = "/home/alyta";
  
  home.packages = with pkgs; [
    # vibes
    neofetch
    cowsay

    # terminal
    kitty

    # command-line utils
    which
    tree
  ];

  # Setup Git
  programs.git = {
    enable = true;
    settings = {
      user.name = "alyta";
      user.email = "lkpz1605@gmail.com";
      init.defaultBranch = "main";
    };
  };

  # you will need to `nix run home-manager/$branch switch --flake $dotfile_dir` 
  # to access home-manager on fresh-install. Afterwards this gives you 
  # home-manager.
  programs.home-manager.enable = true;

  home.stateVersion = "25.11";
}
