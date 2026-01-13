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
    fzf
  ];

  programs.git = {
    enable = true;
    settings.user.name = "Alyssa";
    settings.user.email = "alyssa.renata0@gmail.com";
  };


  # you will need to `nix run home-manager/$branch switch --flake $dotfile_dir` 
  # to access home-manager on fresh-install. Afterwards this gives you 
  # home-manager.
  programs.home-manager.enable = true;

  home.stateVersion = "25.11";
}
