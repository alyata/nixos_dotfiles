{lib, config, pkgs, input, ...}:
{
  programs.waybar = {
    enable = true;
    settings = {
      mainBar = {
        layer = "top";
        position = "top";
        height = 30;
        
        modules-center = ["hyprland/window"];
        modules-left   = ["hyprland/workspaces"];
        modules-right  = ["bluetooth" "network" "pulseaudio" "clock"];

        "hyprland/window" = {
          format = "{class}";
        };

        "bluetooth" = {
          format-on = "󰂯 {num_connections} ";
          format-connected = "󰂯 {num_connections} ";
          format-off       = "󰂯 󰜺 ";
          format-disabled  = "󰂯 󰜺 ";

          tooltip = true;
          tooltip-format-enumerate-connected = "{device_alias}";
          tooltip-format-on        = "connected devices:\n {device_enumerate}";
          tooltip-format-connected = "connected devices:\n {device_enumerate}";
          tooltip-format-off       = "{status}";
          tooltip-format-disabled  = "{status}";

          on-click = "${pkgs.kitty}/bin/kitty --class bluetui \"bluetui\"";
        };

        "network" = {
          format-wifi         = "󰖩 {essid}";
          format-ethernet     = "󰈀";
          format-disconnected = "󰤮";
          format-disabled     = "󰜺";

          tooltip = true;
          tooltip-format              = "{ifname} is ({ipaddr}) via ({gwaddr})";
          tooltip-format-disconnected = "disconnected";
          tooltip-format-disabled     = "disabled";
          on-click = "${pkgs.kitty}/bin/kitty --class impala \"impala\"";
        };

        "pulseaudio" = {
          format = " {volume}%";
          format-bluetooth = "󰂰 {volume}%";
          format-muted = "󰝟 {volume}%";
          scroll-step = 1;

          tooltip = true;
          tooltip-format = "{desc}";

          on-click = "${pkgs.kitty}/bin/kitty --class wiremix \"wiremix\"";
        };

        "clock" = {
          format = " {:%H:%M}";

          tooltip = true;
          tooltip-format = "{:%A %d/%m/%Y}";
        };
      };
    };

    style = ''
      ${((import ../colours/catppuccin.nix) lib).macchiato.css}

      * {
        font-family: JetbrainsMono Nerd Font;
        font-size: 14px;
        min-height: 0;
      }

      #waybar {
        background: @base;
        color: @text;
        margin: 5px 5px;
      }

      #workspaces {
        background-color: @surface0;
        border-radius: 1rem;
        margin: 5px;
        margin-left: 1rem;
      }

      #workspaces button {
        color: @lavender;
      }

      #workspaces button.active {
        background-color: @surface2;
      }

      #workspaces button:hover {
        background-color: white;
        color: @surface0;
      }

      #clock,
      #pulseaudio,
      #network,
      #bluetooth {
        background-color: @surface0;
        padding: 0.5rem 0.5rem;
        margin: 5px 0;
      }

      #clock:hover,
      #pulseaudio:hover,
      #network:hover,
      #bluetooth:hover {
        background-color: @surface2;
      }

      #clock {
        color: @red;
        border-radius: 0px 1rem 1rem 0px;
        margin-right: 1rem;
        padding: 0 0.5rem;
      }

      #pulseaudio {
        color: @yellow;
      }
      
      #network {
        color: @green;
      }

      #bluetooth {
        color: @blue;
        border-radius: 1rem 0px 0px 1rem;
      }
    '';
  };
}
