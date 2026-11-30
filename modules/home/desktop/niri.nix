{ config, lib, username, pkgs, ... }:

{
  home.packages = with pkgs; [
    swaybg
  ];

  { ... }:

  # Run Electron apps under wayland.
  home.sessionVariables = {
    NIXOS_OZONE_WL = "1";
  };

  wayland.windowManager.niri =
  # ----- Variables -----
  let
    # Direction keys.
    left  = "h";
    down  = "j";
    up    = "k";
    right = "l";

    # Default programs.
    terminal    = "alacritty";
    filemanager = "nautilus";
    browser     = "firefox";
    menu        = "rofi";

    # Color variables.
    background = "#1d2021";
    foreground = "#ebdbb2";
    gray       = "#928374";
    green      = "#98971a";
    lightGreen = "#b8bb26";
    red        = "#fb4934";
    blue       = "#458588";
    lightBlue  = "#83a598";
    purple     = "#b16286";

    # Magic numbers.
    borderSize      = 4;
    titleBorderSize = 2;

    # Wallpaper, relative to this file (modules/home/common/niri.nix).
    wallpaperPath = ../../../assets/niri/wallpaper.png;

  in
  {
    enable = true;
    settings = {
      # ----- General Settings -----

      # Ask windows to disable their client-side decorations.
      prefer-no-csd = {};

      # Disable hotkey overlay at startup.
      hotkey-overlay.skip-at-startup = {};

      # ----- Input Settings -----
      input = {
        # General keyboard settings.
        keyboard = {
          xkb = {
            layout = "br";
            # Swap escape and CapsLock.
            options = "caps:swapescape";
          };
          # Enable numlock by default.
          numlock = {};
        };
      };

      # ----- Keybindings -----
      binds = {

        # Binding modes are implemented through wlr-which-key.
        "Control+Alt+Delete".spawn = ["wlr-which-key" "-k" "Ctrl+Alt+Delete"];

        # Open a terminal.
        "Mod+Return".spawn = terminal;
        # Open file manager.
        "Mod+e".spawn = filemanager;
        # Open default browser.
        "Mod+b".spawn = ["firefox"];
        # Open secondary browser.
        # "Mod+Shift+b".spawn = ["flatpak" "run" "com.brave.Browser"];
        # Open application launcher.
        "Mod+d".spawn = ["rofi" "-show" "drun"];
        # Open bluetooth manager.
        "Mod+F11".spawn = ["alacritty" "--class=bluetui" "-e" "bluetui"];
        # Open clipboard history.
        "Mod+v".spawn = ["clipboard-history"];
        # Lock screen.
        "Mod+Escape".spawn = ["swaylock"];

        # Close focused window.
        "Mod+c".close-window = {};
        "Alt+F4".close-window = {};

        # Change window focus.
        "Mod+${up}".focus-window-up = {};
        "Mod+${right}".focus-column-right = {};
        "Mod+${down}".focus-window-down = {};
        "Mod+${left}".focus-column-left = {};

        # Move focused window.
        "Mod+Shift+${up}".move-window-up = {};
        "Mod+Shift+${right}".move-column-right = {};
        "Mod+Shift+${down}".move-window-down = {};
        "Mod+Shift+${left}".move-column-left = {};

        # Focus first / last column.
        "Mod+p".focus-column-last = {};
        "Mod+q".focus-column-first = {};

        # Move column to the beginning or the end of the workspace.
        "Mod+Shift+p".move-column-to-last = {};
        "Mod+Shift+q".move-column-to-first = {};

        # The following binds move the focused window in and out of a column.
        # If the window is alone, they will consume it into the nearby column to the side.
        # If the window is already in a column, they will expel it out.
        "Mod+BracketLeft".consume-or-expel-window-left = {};
        "Mod+BracketRight".consume-or-expel-window-right = {};

        # Center all fully visible columns on screen.
        "Mod+n".center-visible-columns = {};

        # Toggle tabbed column display mode.
        # Windows in this column will appear as vertical tabs,
        # rather than stacked on top of each other.
        #"Mod+w".toggle-column-tabbed-display = {};

        # Cycle through presets.
        "Mod+R".switch-preset-column-width = {};
        "Mod+Shift+R".switch-preset-window-height = {};

        # Toogle overview.
        "Mod+o".toggle-overview = {};

        # Stop keyboard inhibiting to prevent applications from making yous session hostage.
        "Mod+F1" = {
          _props.allow-inhibiting = false;
          toggle-keyboard-shortcuts-inhibit = {};
        };

        # Enter fullscreen mode.
        "Mod+f".fullscreen-window = {};

        # Maxime actions.
        "Mod+m".maximize-window-to-edges = {};
        "Mod+Shift+m".maximize-column = {};

        # Toogle tiling / floating.
        "Mod+space".toggle-window-floating = {};
        # Change focus between tiling / floating windows.
        "Mod+Shift+space".switch-focus-between-floating-and-tiling = {};

        # Take a fullscreen screenshot, save it, and copy to clipboard.
        "Print".screenshot-screen._props.show-pointer = false;
        # The same, but using the GUI to select a region instead.
        "Shift+Print".screenshot._props.show-pointer = false;
        # Take a screenshot of a particular window.
        "Control+Print".screenshot-window = {};

        # ----- Workspace Bindings -----

        # Named workspaces a declared in the 'General Settings' category.
        # Focus to a named workspace.
        "Mod+1".focus-workspace = "chat";
        "Mod+2".focus-workspace = "anki";
        #"Mod+3".focus-workspace = "productivity";

        # Move column to named workspace.
        "Mod+Shift+1".move-column-to-workspace = "chat";
        "Mod+Shift+2".move-column-to-workspace = "anki";
        #"Mod+Shift+3".move-column-to-workspace = "productivity";

        # Switch to the next / previous workspace.
        "Mod+Control+${down}".focus-workspace-down = {};
        "Mod+Control+${up}".focus-workspace-up = {};
        "Mod+Page_Down".focus-workspace-down = {};
        "Mod+Page_Up".focus-workspace-up = {};

        # Focus first / last workspace.
        "Mod+Home".focus-workspace = 1;
        "Mod+Shift+i".focus-workspace = 1;
        # Focusing a workspace with an index higher than the current last
        # makes so that last one ist focused.
        "Mod+I".spawn = ["bash" "-c" "niri msg --json workspaces | jq '[.[] | select(.active_window_id != null)] | sort_by(.idx) | last | .idx' | xargs niri msg action focus-workspace"];
        "Mod+End".spawn = ["bash" "-c" "niri msg --json workspaces | jq '[.[] | select(.active_window_id != null)] | sort_by(.idx) | last | .idx' | xargs niri msg action focus-workspace"];

        # Focus previous workspace.
        "Mod+Tab".focus-workspace-previous = {};

        # Move current workspace up or down.
        "Mod+Control+Alt+${up}".move-workspace-up = {};
        "Mod+Control+Alt+${down}".move-workspace-down = {};

        # Move column to the next / previous workspace.
        "Mod+Control+Shift+${down}".move-column-to-workspace-down = {};
        "Mod+Control+Shift+${up}".move-column-to-workspace-up = {};
        "Mod+Control+Page_Down".move-column-to-workspace-down = {};
        "Mod+Control+Page_Up".move-column-to-workspace-up = {};

        # Move through workspaces with the mouse wheel.
        "Mod+WheelScrollDown" = {
          _props.cooldown-ms = 150;
          focus-workspace-down = {};
        };
        "Mod+WheelScrollUp" = {
          _props.cooldown-ms = 150;
          focus-workspace-up = {};
        };

        # Move column through workspaces with the mouse wheel.
        "Mod+Shift+WheelScrollDown" = {
          _props.cooldown-ms = 150;
          focus-column-right = {};
        };
        "Mod+Shift+WheelScrollUp" = {
          _props.cooldown-ms = 150;
          focus-column-left = {};
        };

        # --- Notification Keybindings ---

        # Show the last dismissed notification again (replaces the swaync bind).
        "Mod+Shift+n".spawn = ["makoctl" "restore"];
        # Toggle do-not-disturb.
        "Mod+Shift+d".spawn = ["toggle-dnd"];
        # Dismiss the newest notification / all notifications.
        "Mod+BackSpace".spawn = ["makoctl" "dismiss"];
        "Mod+Shift+BackSpace".spawn = ["makoctl" "dismiss" "--all"];
        # Run the default action of the newest notification.
        "Mod+Control+n".spawn = ["makoctl" "invoke"];
      };

      # ----- Layout Settings -----
      layout = {
        # Gaps between windows.
        gaps = 16;
        # Whether focused columns will be centered or not.
        center-focused-column = "never";
        # Preset column widths that can be cycled through with "switch-preset-column-width".
        preset-column-widths._children = [
          # Set the widths in proportions to the whole screen. (Gaps included.)
          { proportion = 0.25; } #  25%
          { proportion = 0.50; } #  50%
          { proportion = 0.75; } #  75%
          { proportion = 1.00; } # 100%
        ];
        # Preset window heights that can be cycled through with "switch-preset-window-height".
        preset-window-heights._children = [
          # Set the heights in proportions to the whole screen. (Gaps included.)
          { proportion = 0.25; } #  25%
          { proportion = 0.50; } #  50%
          { proportion = 0.75; } #  75%
          { proportion = 1.00; } # 100%
        ];
        # Default width for columns when they are created.
        default-column-width.proportion = 0.50;

        # Disable the (outer) focus ring.
        focus-ring.off = {};

        # Overall appearance of the border.
        border = {
          on = {};
          # How many pixels it extends from the windows.
          width = borderSize;
          # Color of the border on the active window.
          active-color = green;
          # Color of the border on inactive windows.
          inactive-color = background;
          # The color of the border when a window is requesting attention.
          urgent-color = red;
        };
      };

      # ----- Animation Settings -----
      # Slow down all animations by this factor. Values below 1 speed them up instead.
      animations.slowdown = 0.9;

      # ----- Ordered / repeated nodes -----
      # Named workspaces, startup commands, outputs and window rules can appear
      # more than once, so they live in `_children` (order is preserved).
      _children = [
        # ----- Named Workspaces -----
        # Workspaces are created in this order.
        { workspace._args = ["chat"]; }
        { workspace._args = ["anki"]; }
        # { workspace._args = ["productivity"]; }

        # ----- Startup Commands -----
        ## Set up wallpaper:
        # Set up wallpaper.
        {
          spawn-at-startup._args = [
            "${pkgs.swaybg}/bin/swaybg"
            "--image" "${wallpaperPath}"
            "--mode" "fill"
          ];
        }
        ## Open Anki.
        #{ spawn-sh-at-startup._args = ["sleep 10 && flatpak run net.ankiweb.Anki"]; }
        ## Fix weird issues with xdg-open like Libredirect no working on Firefox.
        ## See: https://github.com/NixOS/nixpkgs/issues/189851#issuecomment-1956116822
        #{ spawn-at-startup._args = ["update-desktop-database" "~/.local/share/applications"]; }
        #{ spawn-at-startup._args = ["update-desktop-database" "~/.local/share/flatpaks/exports/share/applications"]; }
        ## Set up a persistent clipboard (keep contents even if application closes).
        ## { spawn-at-startup._args = ["wl-clip-persist" "--clipboard" "regular"]; }

        # ----- Window Rules -----
        {
          # Match application windows and make them open on floating mode.
          window-rule._children = [
            { match._props.app-id = "bluetui"; }
            { match._props.app-id = "pavucontrol"; }
            { match._props.app-id = "com.network.manager"; }
            { match._props.app-id = "io.github.ilya_zlobintsev.LACT"; }
            # Target Anki addon configuration windows.
            { match._props = { app-id = "net.ankiweb.Anki"; title = "(?i)configure"; }; }
            { match._props.app-id = "org.gnome.Calculator"; }
            # Initial Kdenlive window.
            { match._props.title = "Kdenlive"; }
            { open-floating = true; }
          ];
        }
        {
          # Make certain windows slightly larger on startup.
          window-rule._children = [
            { match._props.app-id = "bluetui"; }
            { match._props.app-id = "pavucontrol"; }
            # Use the 'fixed' property to define the value in pixels.
            { default-column-width.fixed = 1200; }
            { default-window-height.fixed = 900; }
          ];
        }
        {
          # Set specific window size for nmgui.
          window-rule._children = [
            { match._props.app-id = "com.network.manager"; }
            # Use the 'fixed' property to define the value in pixels.
            { default-column-width.fixed = 800; }
            { default-window-height.fixed = 500; }
          ];
        }
        {
          # Set specific window size for ProtonVPN gtk.
          window-rule._children = [
            { match._props = { app-id = "(protonvpn)"; title = "Proton VPN"; }; }
            # Use the 'fixed' property to define the value in pixels.
            { default-column-width.fixed = 380; }
            { default-window-height.fixed = 520; }
            { open-floating = true; }
          ];
        }
        {
          # Set specific window size for GNOME calculator.
          window-rule._children = [
            { match._props.app-id = "org.gnome.Calculator"; }
            # Use the 'fixed' property to define the value in pixels.
            { default-column-width.fixed = 430; }
          ];
        }
        {
          # Block the following Windows from screencasting, and from
          # fullscreen window capture previews from third-party screenshot tools.
          window-rule._children = [
            # Planify.
            { match._props.title = "^Planify$"; }
            # WhatsApp brave web app.
            { match._props.app-id = "FFPWA-01KRJ4GWF7J7CA483QCM05QTXW"; }
            # Discord.
            { match._props.app-id = "com.discordapp.Discord"; }
            # Telegram.
            { match._props.app-id = "org.telegram.desktop"; }
            { block-out-from = "screen-capture"; }
          ];
        }
        {
          # Automatically focus VSCodium floating dialogs, to prevent them from showing
          # behind when in fullscreen.
          window-rule._children = [
            { match._props.app-id = "codium"; }
            { open-focused = true; }
          ];
        }

        # ----- Workspace Window Rules -----
        {
          # Open message apps to 'chat' workspace.
          window-rule._children = [
            { match._props.app-id = "com.discordapp.Discord"; }
            { match._props = { app-id = "FFPWA-01KRJ4GWF7J7CA483QCM05QTXW"; title = "WhatsApp Web"; }; }
            { match._props.app-id = "org.telegram.desktop"; }
            { open-on-workspace = "chat"; }
            { open-maximized-to-edges = true; }
          ];
        }
        #{
        #   # Open productivity apps to 'productivity' workspace.
        #   window-rule._children = [
        #     { match._props.app-id = "org.gnome.Calendar"; }
        #     { match._props.title = "^Planify$"; }
        #     { open-on-workspace = "productivity"; }
        #     #{ open-maximized-to-edges = true; }
        #   ];
        # }
        {
          # Open Anki apps to 'anki' workspace.
          window-rule._children = [
            { match._props.app-id = "net.ankiweb.Anki"; }
            { open-on-workspace = "anki"; }
            { open-maximized-to-edges = true; }
          ];
        }
      ];
    };
  };
}