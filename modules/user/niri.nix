{ lib, pkgs, ... }:

{
  home.pointerCursor = {
    enable = true;
    package = pkgs.rose-pine-cursor;
    name = "BreezeX-RosePine-Linux";
    size = 24;
    # Tells HM to link the icon files to ~/.icons and ~/.local/share/icons
    gtk.enable = true;
    x11.enable = true;
  };

  wayland.windowManager.niri = {
    enable = true;
    package = pkgs.niri;
    # For X11 apps; the module installs it for you
    xwaylandSatellitePackage = pkgs.xwayland-satellite;

    settings = {
      prefer-no-csd = { };

      cursor = {
        xcursor-theme = "BreezeX-RosePine-Linux";
        xcursor-size = 24;
      };

      input = {
        keyboard = {
          xkb.layout = "us";
          repeat-delay = 600;
          repeat-rate = 25;
          track-layout = "global";
        };
        touchpad = {
          tap = { };
          natural-scroll = { };
        };
      };

      # Repeated top-level nodes go in _children
      _children = [
        { spawn-at-startup = [
            "dbus-update-activation-environment" "--systemd"
            "WAYLAND_DISPLAY" "DISPLAY"
            "XDG_CURRENT_DESKTOP" "XDG_SESSION_TYPE"
          ];
        }
        # Noctalia shell
        { spawn-at-startup = [ "noctalia" ]; }
        # Polkit authentication agent
        { spawn-at-startup = [ "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1" ]; }
      ];

      switch-events.lid-close.spawn = [ "systemctl" "suspend" ];

      layout = {
        gaps = 8;
        center-focused-column = "never";
        preset-column-widths._children = [
          { proportion = 0.33333; }
          { proportion = 0.5; }
          { proportion = 0.66667; }
        ];
        default-column-width.proportion = 0.5;
        focus-ring.off = { };
        border.off = { };
      };

      binds = {
        # --- Apps ---
        "Mod+Return".spawn = [ "kitty" ];
        "Mod+B".spawn = [ "firefox" ];
        "Mod+E".spawn = [ "thunar" ];
        "Mod+Q".close-window = { };

        # --- Noctalia ---
        "Alt+Space".spawn = [ "noctalia" "msg" "panel-toggle" "launcher" ];
        "Mod+N".spawn = [ "noctalia" "msg" "panel-toggle" "control-center" "notifications" ];
        "Mod+L".spawn = [ "noctalia" "msg" "session" "lock" ];

        # --- Utilities ---
        "Mod+C".screenshot = { };
        "Mod+Shift+C".screenshot-screen = { };
        "Mod+Shift+E".quit = { };

        # --- Window management ---
        "Mod+Shift+F".fullscreen-window = { };
        "Mod+V".center-column = { };

        # --- Focus ---
        "Mod+Left".focus-column-left = { };
        "Mod+Right".focus-column-right = { };
        "Mod+Up".focus-window-up = { };
        "Mod+Down".focus-window-down = { };

        # --- Move ---
        "Mod+Shift+Left".move-column-left = { };
        "Mod+Shift+Right".move-column-right = { };
        "Mod+Shift+Up".move-window-up = { };
        "Mod+Shift+Down".move-window-down = { };

        # --- Scrolling ---
        "Mod+WheelScrollDown".focus-column-right = { };
        "Mod+WheelScrollUp".focus-column-left = { };
        "Mod+Page_Down".focus-column-right = { };
        "Mod+Page_Up".focus-column-left = { };

        # --- Stacking and width ---
        "Mod+Comma".consume-window-into-column = { };
        "Mod+Period".expel-window-from-column = { };
        "Mod+Minus".set-column-width = "-10%";
        "Mod+Equal".set-column-width = "+10%";

        # --- Media keys ---
        "XF86AudioRaiseVolume".spawn = [ "wpctl" "set-volume" "@DEFAULT_AUDIO_SINK@" "5%+" ];
        "XF86AudioLowerVolume".spawn = [ "wpctl" "set-volume" "@DEFAULT_AUDIO_SINK@" "5%-" ];
        "XF86AudioMute".spawn = [ "wpctl" "set-mute" "@DEFAULT_AUDIO_SINK@" "toggle" ];
        "XF86AudioMicMute".spawn = [ "wpctl" "set-mute" "@DEFAULT_AUDIO_SOURCE@" "toggle" ];
        "XF86MonBrightnessUp".spawn = [ "brightnessctl" "s" "10%+" ];
        "XF86MonBrightnessDown".spawn = [ "brightnessctl" "s" "10%-" ];
        "XF86AudioNext".spawn = [ "playerctl" "next" ];
        "XF86AudioPause".spawn = [ "playerctl" "play-pause" ];
        "XF86AudioPlay".spawn = [ "playerctl" "play-pause" ];
        "XF86AudioPrev".spawn = [ "playerctl" "previous" ];
      }
      # Workspaces 1-10, with workspace 10 on the 0 key
      // lib.listToAttrs (lib.concatMap (n:
        let key = toString (lib.mod n 10);
        in [
          { name = "Mod+${key}"; value.focus-workspace = n; }
          { name = "Mod+Shift+${key}"; value.move-column-to-workspace = n; }
        ]) (lib.range 1 10));
    };
  };
}
