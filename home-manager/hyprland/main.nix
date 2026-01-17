{lib, config, pkgs, inputs, ... }: let
colours = (import ../colours/catppuccin.nix).macchiato;
in {
  imports = [
    ./waybar.nix
    ./cursor.nix
  ];
  home.packages = with pkgs; [
    hyprlauncher
  ];

  services.hyprpaper.enable = true;
  services.hyprpaper.settings = {
    preload   = ["${../../images/wp.png}"]; 
    wallpaper = [ "eDP-1, ${../../images/wp.png}" ];
  };

  wayland.windowManager.hyprland = {
    enable = true;
    package = pkgs.hyprland;
    xwayland.enable = true;

    settings = {
      misc = {
        force_default_wallpaper = -1; # Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo = false; # If true disables the random hyprland logo / anime girl background. :(
      };
      exec-once = [
        "hyprpaper"
        "waybar"
      ];

      input = {
        # Specify keyboard layout
        kb_layout = "gb";
        kb_variant = "";
        # Swap caps with escape
        kb_options = "caps:swapescape";
        
        # Window focus follows mouse
        follow_mouse = 1;
      };

      # use i3-style binary tree layout
      general.layout = "dwindle";  
      # allow resizing by clicking and dragging at border
      general.resize_on_border = true;

      "$terminal" = "kitty";
      "$menu" = "hyprlauncher"; #the app-launcher to use

      "$mainMod" = "SUPER";
      
      bind = let # keybinds
        # ...for aps
        apps = [
          "$mainMod, Q,     exec, $terminal"
          "$mainMod, space, exec, $menu"
        ];
        commands = [
          "$mainMod, escape, killactive,"
          "$mainMod, V, togglefloating,"
          "$mainMod, P, pseudo,"
          "$mainMod, J, togglesplit,"
        ];
        # ...for navigating between windows 
        navigation = [
          "$mainMod, left,  movefocus, l"
          "$mainMod, right, movefocus, r"
          "$mainMod, up,    movefocus, u"
          "$mainMod, down,  movefocus, d"
          "$mainMod, H,     movefocus, l"
          "$mainMod, L,     movefocus, r"
          "$mainMod, K,     movefocus, u"
          "$mainMod, J,     movefocus, d"
        ];
        # ...for switching between workspaces
        switch = [
          "$mainMod, 1, workspace, 1"
          "$mainMod, 2, workspace, 2"
          "$mainMod, 3, workspace, 3"
        ];
        # ...for moving active window to a workspace
        move = [
          "$mainMod SHIFT, 1, movetoworkspace, 1"
          "$mainMod SHIFT, 2, movetoworkspace, 2"
          "$mainMod SHIFT, 3, movetoworkspace, 3"
        ];
      in apps ++ commands ++ navigation ++ switch ++ move;

      # keybind for moving windows with mainMod + LMB 
      # and dragging
      bindm = [
        "$mainMod, mouse:272, movewindow"
      ];
      
      bindel = [
        ",XF86AudioRaiseVolume, exec, wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"
        ",XF86AudioLowerVolume, exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
        ",XF86AudioMute, exec, wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
        ",XF86AudioMicMute, exec, wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"
        ",XF86MonBrightnessUp, exec, brightnessctl -e4 -n2 set 5%+"
        ",XF86MonBrightnessDown, exec, brightnessctl -e4 -n2 set 5%-"
      ];

      # Look and Feel
      general = {
        gaps_in  = 5;         # gaps between windows
        gaps_out = 40;        # gap between window and screen boundary
        border_size = 2;      # size of window borders
        
        # colour
        # border colour on active window
        "col.active_border" = "${colours.red}"; 
        # border colour on inactive windows
        "col.inactive_border" = "${colours.base}"; 
      };

      decoration = {
        rounding = 10;
      };
    };
  };
}
