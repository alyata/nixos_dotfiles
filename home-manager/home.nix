{ lib, config, pkgs, inputs, ... }: {

  imports = [];

  home.username = "alyta";
  home.homeDirectory = "/home/alyta";
  
  home.packages = with pkgs; [
    # vibes
    neofetch
    cowsay

    # command-line utils
    which
    tree
  ];

  programs.git = {
    enable = true;
    userName = "Alyssa";
    userEmail = "alyssa.renata0@gmail.com";
  };


  # you will need to `nix run home-manager/$branch switch --flake $dotfile_dir` 
  # to access home-manager on fresh-install. Afterwards this gives you 
  # home-manager.
  programs.home-manager.enable = true;

  home.stateVersion = "25.11";
}
