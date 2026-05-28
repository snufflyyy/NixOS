{ pkgs, vars, ... }:

{  
  programs.waybar = {
    enable = true;

    package = pkgs.waybar;

    settings.main = {
      layer = "top";
      position = "top";

      modules-left = [ "custom/launcher" "clock" ];
      modules-center = [ "hyprland/workspaces" ];
      modules-right = [ "tray" "group/system" "custom/power" ];

      "custom/launcher" = {
        format = "";
        on-click = "rofi -show drun";
        tooltip = false;
      };

      "clock" = {
        format = " {:%I:%M  %e %b}";
        interval = 1;
        tooltip-format = "<tt>{calendar}</tt>";
      };

      "hyprland/workspaces" = {
        format = "{icon}";
        format-icons = {
          active = "";
          default = "";
          empty = "";
        };
        persistent-workspaces = {
           "*" = [ 1 2 3 4 5 ];
        };
      };

      "tray" = {
        spacing = 5;
      };

      "group/system" = {
        orientation = "horizontal";
        modules = [ "pulseaudio" "bluetooth" "network" ];
      };

      "pulseaudio" = {
        format = "{icon}";
        tooltip-format = "{volume}%";
        format-muted = "";
        format-icons = {
          headphone = "";
          default = [ "" "" ];
        };
        scroll-step = 2.5;
        on-click = "pavucontrol";
      };

      "bluetooth" = {
        format = "";
        tooltip-format = "{controller_alias}\t{controller_address}";
        tooltip-format-connected = "{controller_alias}\t{controller_address}\n\n{device_enumerate}";
        tooltip-format-enumerate-connected = "{device_alias}\t{device_address}";
        on-click = "bluetui";
      };

      "network" = {
        format-wifi = "{icon}";
        format-ethernet = "󰈀";
        format-disconnected = "";
        format-icons = [ "󰤟" "󰤢" "󰤥" "󰤨" ];
        tooltip-format-wifi = "{essid}\t{ipaddr}/{cidr}\t({signalStrength}%)";
        tooltip-format-ethernet = "🖧 {ifname}";
        on-click = "nmtui";
      };

      "custom/power" = {
        format = "⏻";
        on-click = "sh /home/braden/.config/scripts/power-rofi.sh";
        tooltip = false;
      };
    };

    style = ''
      * {
        font-size: ${vars.waybarFontSize}px;
        font-family: "${vars.font} Propo";
        font-weight: bold;

        background-color: transparent;
      }

      #tray menu,
      tooltip {
        background-color: alpha(#${vars.backgroundColor}, 0.8);
        border-color: alpha(#${vars.borderColor}, 0.75);
        border-radius: ${vars.borderRadius}px;
        border-width: ${vars.borderSize}px;
        border-style: solid;
        color: #ffffff;
      }

      #clock,
      #workspaces,
      #tray,
      #system,
      #custom-power,
      #custom-launcher {
        background-color: alpha(#${vars.backgroundColor}, 0.8);
        border-color: alpha(#${vars.borderColor}, 0.75);
        border-radius: ${vars.borderRadius}px;
        border-width: ${vars.borderSize}px;
        border-style: solid;
        color: #ffffff;

        margin: 10px 10px 0px 10px;
      }

      #clock,
      #custom-power,
      #custom-launcher,
      #tray {
        padding: 0px 10px;
      }

      #workspaces,
      #system {
        padding: 0px 5px;
      }

      #tray,
      #system {
        margin-right: 0px;
      }

      #clock {
        margin-left: 0px;
      }

      #pulseaudio,
      #bluetooth,
      #network {
        padding: 0px 5px;
      }

      #workspaces button {
        color: #303030;
      }

      #workspaces button.active {
        color: alpha(#${vars.borderColor}, 0.8);
      }
    '';
  };  
}
