{lib, config, pkgs, inputs, ... }: let
colours = (import ../colours/catppuccin.nix lib).macchiato.hyprland;
in {
  imports = [
    ./waybar.nix
    ./cursor.nix
  ];
  home.packages = with pkgs; [
    hyprlauncher
    # hyprshutdown - this is not yet in current release =(
  ];

  services.hyprpaper.enable = true;
  services.hyprpaper.settings = {
    preload   = ["${../../images/wp.png}"]; 
    wallpaper = [ "eDP-1, ${../../images/wp.png}" ];
  };

  wayland.windowManager.hyprland = {
    enable = true;
    package = pkgs.hyprland;
    xwayland.enable = false;

    settings = {
      exec-once = [
        "hyprpaper"
        "waybar"
      ];

      monitorv2 = [
        { 
          output   = "eDP-1"; # built-in monitor
          mode     = "1920x1080@60";
          position = "0x0";
          scale    = "1.5";
        }
        { 
          output   = ""; # external monitor
          mode     = "preferred";
          position = "auto-center-up"; # place above built-in monitor
          scale    = "auto";
        }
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
        # ...for apps
        apps = [
          "$mainMod, Q,     exec, $terminal"
          "$mainMod, space, exec, $menu"
        ];
        commands = [
          "$mainMod, escape, killactive,"
          "$mainMod, V, togglefloating,"
          "$mainMod, P, pseudo,"
          "$mainMod, J, togglesplit,"
          "$mainMod SHIFT, backspace, exec, command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch exit"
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
        # ...for moving active window in a direction
        move_window = [
          "$mainMod SHIFT, left,  movewindow, l"
          "$mainMod SHIFT, right, movewindow, r"
          "$mainMod SHIFT, up,    movewindow, u"
          "$mainMod SHIFT, down,  movewindow, d"
          "$mainMod SHIFT, H,     movewindow, l"
          "$mainMod SHIFT, L,     movewindow, r"
          "$mainMod SHIFT, K,     movewindow, u"
          "$mainMod SHIFT, J,     movewindow, d"
        ];
        # ...for switching between workspaces
        switch = [
          "$mainMod, 1, workspace, 1"
          "$mainMod, 2, workspace, 2"
          "$mainMod, 3, workspace, 3"
        ];
        # ...for moving active window to a workspace
        move_workspace = [
          "$mainMod SHIFT, 1, movetoworkspace, 1"
          "$mainMod SHIFT, 2, movetoworkspace, 2"
          "$mainMod SHIFT, 3, movetoworkspace, 3"
        ];
      in apps ++ commands ++ navigation ++ move_window ++ switch ++ move_workspace;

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
