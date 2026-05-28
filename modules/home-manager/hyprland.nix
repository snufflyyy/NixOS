{ pkgs, config, lib, vars, ... }:

{
  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = false; # conflicts with UWSM set in configuration.nix
    configType = "hyprlang";
    settings = {
      monitor = vars.hyprlandMonitors;
      
      exec-once = [
        "hyprpolkitagent"
        "hypridle"
        "hyprpaper"
        "waybar"
      ];

      "$mod" = "SUPER";
      "$terminal" = "ghostty +new-window";
      "$app-launcher" = "rofi -show drun";
      "$web-browser" = "librewolf";
      "$file-manager" = "nautilus";
      "$code-editor" = "zeditor";
      "$music-player" = "spotify";
      "$discord" = "flatpak run com.discordapp.Discord";
      "$jellyfin" = "jellyfin-desktop";
      "$obsidian" = "obsidian";

      general = {
        layout = "dwindle";

        gaps_in = 5;
        gaps_out = 10;
        border_size = lib.strings.toInt vars.borderSize;

        "col.active_border" = "rgba(${vars.borderColor}${vars.borderColorTransparency})";
        "col.inactive_border" = "rgba(${vars.inactiveBorderColor}${vars.borderColorTransparency})";
      };

      dwindle = {
        preserve_split = true;
      };

      decoration = {
        rounding = lib.strings.toInt vars.borderRadius;
        rounding_power = 2;

        blur = {
          enabled = vars.hyprlandBlur;
          size = 4;
          passes = 2;

          noise = 0.03;
        };

        shadow = {
          enabled = vars.hyprlandShadow;

          range = 15;
          render_power = 3;

          color = "rgba(1a1a1aee)";
        };
      };

      layerrule = [
        "blur on, match:namespace waybar"
        "blur_popups on, match:namespace waybar"
        "ignore_alpha 0.5, match:namespace waybar"
        "blur on, match:namespace swayosd"
        "ignore_alpha 0.5, match:namespace swayosd"
        "blur on, match:namespace rofi"
        "ignore_alpha 0.5, match:namespace rofi"
        "blur on, match:namespace notifications"
        "ignore_alpha 0.5, match:namespace notifications"
      ];

      animations = {
        enabled = vars.hyprlandAnimations;

        bezier = [
          "easeOutQuint,   0.23, 1,    0.32, 1"
          "easeInOutCubic, 0.65, 0.05, 0.36, 1"
          "linear,         0,    0,    1,    1"
          "almostLinear,   0.5,  0.5,  0.75, 1"
          "quick,          0.15, 0,    0.1,  1"
        ];

        animation = [
          "global,        1,     10,    default"
          "border,        1,     5.39,  easeOutQuint"
          "windows,       1,     4.79,  easeOutQuint"
          "windowsIn,     1,     4.1,   easeOutQuint, popin 87%"
          "windowsOut,    1,     1.49,  linear,       popin 87%"
          "fadeIn,        1,     1.73,  almostLinear"
          "fadeOut,       1,     1.46,  almostLinear"
          "fade,          1,     3.03,  quick"
          "layers,        1,     3.81,  easeOutQuint"
          "layersIn,      1,     4,     easeOutQuint, fade"
          "layersOut,     1,     1.5,   linear,       fade"
          "fadeLayersIn,  1,     1.79,  almostLinear"
          "fadeLayersOut, 1,     1.39,  almostLinear"
          "workspaces,    1,     1.94,  almostLinear, fade"
          "workspacesIn,  1,     1.21,  almostLinear, fade"
          "workspacesOut, 1,     1.94,  almostLinear, fade"
          "zoomFactor,    1,     7,     quick"
        ];
      };

      misc = {
        disable_hyprland_logo = true;
        disable_splash_rendering = false;
      };

      env = [
      ];

      xwayland = {
        force_zero_scaling = true;
      };

      input = {
        kb_layout = "us";
        sensitivity = -0.75;
      };

      windowrule = {
        name = "suppress-maximize-events";
        match.class = ".*";
        suppress_event = "maximize";
      };

      bind = [
        "$mod, T, exec, $terminal"
        "$mod, SPACE, exec, $app-launcher"
        "$mod, F, exec, $web-browser"
        "$mod, E, exec, $file-manager"
        "$mod, Z, exec, $code-editor"
        "$mod, D, exec, $discord"
        "$mod, S, exec, $music-player"
        "$mod, J, exec, $jellyfin"
        "$mod, O, exec, $obsidian"
        "$mod, Q, killactive"
        "$mod, V, togglefloating"
        #"$mod, L, exec, hyprlock"
        "$mod, P, exit"

        "$mod, left, movefocus, l"
        "$mod, right, movefocus, r"
        "$mod, up, movefocus, u"
        "$mod, down, movefocus, d"

        "$mod, 1, workspace, 1"
        "$mod, 2, workspace, 2"
        "$mod, 3, workspace, 3"
        "$mod, 4, workspace, 4"
        "$mod, 5, workspace, 5"
        "$mod, 6, workspace, 6"
        "$mod, 7, workspace, 7"
        "$mod, 8, workspace, 8"
        "$mod, 9, workspace, 9"
        "$mod, 0, workspace, 10"

        "$mod SHIFT, 1, movetoworkspace, 1"
        "$mod SHIFT, 2, movetoworkspace, 2"
        "$mod SHIFT, 3, movetoworkspace, 3"
        "$mod SHIFT, 4, movetoworkspace, 4"
        "$mod SHIFT, 5, movetoworkspace, 5"
        "$mod SHIFT, 6, movetoworkspace, 6"
        "$mod SHIFT, 7, movetoworkspace, 7"
        "$mod SHIFT, 8, movetoworkspace, 8"
        "$mod SHIFT, 9, movetoworkspace, 9"
        "$mod SHIFT, 0, movetoworkspace, 10"
      ];

      bindm = [
        "$mod, mouse:272, movewindow"
        "$mod, mouse:273, resizewindow"
      ];

      bindel = [
        ",XF86AudioRaiseVolume, exec, swayosd-client --output-volume raise"
        ",XF86AudioLowerVolume, exec, swayosd-client --output-volume lower"
        ",XF86AudioMute, exec, swayosd-client --output-volume mute-toggle"
        ",XF86AudioMicMute, exec, swayosd-client --input-volume mute-toggle"
        ",XF86MonBrightnessUp, exec, brightnessctl -e4 -n2 set 5%+"
        ",XF86MonBrightnessDown, exec, brightnessctl -e4 -n2 set 5%-"
      ];

      bindl = [
        ",XF86AudioNext, exec, playerctl next"
        ",XF86AudioPause, exec, swayosd-client --playerctl play-pause"
        ",XF86AudioPlay, exec, swayosd-client --playerctl play-pause"
        ",XF86AudioPrev, exec, playerctl previous"
      ];
    };
  };

  home.pointerCursor = {
    gtk.enable = true;
    name = "Adwaita";
    package = pkgs.adwaita-icon-theme;
  };

  gtk = {
    enable = true;
    theme = {
      name = "adw-gtk3";
      package = pkgs.adw-gtk3;
    };
    iconTheme = {
      name = "Papirus";
      package = pkgs.papirus-icon-theme;
    };
    gtk4.theme = config.gtk.theme;
  };

  dconf.settings = {
    "org/gnome/desktop/interface".color-scheme = "prefer-dark";
  };

  qt = {
    enable = true;
    platformTheme.name = "gtk";
    style = {
      name = "adwaita-dark";
      package = pkgs.adwaita-qt6;
    };
  };

  home.packages = with pkgs; [
    hyprpolkitagent
  ];
}
