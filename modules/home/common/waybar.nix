{ config, pkgs, lib, osConfig ? { }, ... }:

{
  # Enable Waybar.
  programs.waybar = {
    enable = true;

    # Enable systemd integration.
    systemd.enable = true;

    # CSS stylesheet used by the configuration.
    style = ../../../assets/waybar/styles.css;

    settings =
      let
        # ----- Variables -----
        background = "#1d2021";
        foreground = "#ebdbb2";
        gray       = "#928374";
        green      = "#98971a";
        lightGreen = "#b8bb26";
        red        = "#fb4934";
        blue       = "#458588";
        lightBlue  = "#83a598";
        purple     = "#b16286";

        # Laptop profile boolean variable.
        isLaptop = osConfig.custom.profiles.laptop.loaded or false;

        waybarModules = {
          # ----- Module Definitions -----
          
          # Module that displays information on workspaces (virtual desktops).
          "sway/workspaces" = {
            # Represent workspaces with icons defined below.
            format = "{icon}";
            format-icons = {
              default = "";
              # Icon to showcase the current focused workspace.
              focused = "";
            };
            disable-scroll-wraparound = true;
            # This will make sure the following workspaces will always be shown,
            # even when they are unactive.
            # The array contains the monitors on which it should always be present.
            # An empty array means on all monitors.
            persistent-workspaces = {
              "1" = [];
              "2" = [];
              "3" = [];
              "4" = [];
              "5" = [];
              "6" = [];
            };
          };

          # Module that indicates the current Sway binding mode:
          "sway/mode" = {
            # The binding mode name will be inserted into the {}
            format = "{}";
          };

          "niri/workspaces" = {
            format = "{icon}";
            format-icons = {
              # Named workspaces:
              #chat = "󰭹";
              #productivity = "󰢧";
              #anki = "";

              # Icons by state:
              default = "";
              # Icon to showcase the current focused workspace.
              focused = "";
            };
            # Add scroll behavior to the module.
            on-scroll-up = "niri msg action focus-workspace-up";
            on-scroll-down = "niri msg action focus-workspace-down";
          };

          # System tray module.
          tray = {
            icon-size = 18;
            spacing = 20;
          };

          # Clock module to display current time and date.
          # It also has a calendar on hover.
          clock = {
            format = "{:%H\n%M}";
            # A right click will toggle between formats.
            #format-alt = "{:%a, %b %d, %Y}";
            # Display a calendar on hover.
            tooltip-format = "<tt><big>{calendar}</big></tt>";
            # No timezone set: the system's local timezone is used.
            calendar = {
              mode = "month";
              format = {
                months = "<span color='#ebdbb2'>{}</span>";
                days = "<span color='#928374'>{}</span>";
                weekdays = "<span color='#458588'>{}</span>";
                today = "<span color='#b8bb26'>{}</span>";
              };
            };
            actions = {
              # Use mouse whell to scroll to next/previous months on the calendar.
              on-scroll-up = "shift_down";
              on-scroll-down = "shift_up";
            };
          };

          # Bluetooth module.
          bluetooth = {
            on-click = "alacritty --class=bluetui -e bluetui";
            # Toggle Bluetooth on and off with a right click.
            on-click-right = "bluetoothctl show | grep -q 'Powered: yes' && bluetoothctl power off || bluetoothctl power on";
            format = "";
            # Get rid of icon if there is no bluetooth controller.
            format-no-controller = "";
            # If no device is connected, show it in the tooltip. 
            tooltip-format = "{num_connections} connected";
            tooltip-format-connected = "{device_enumerate}";
            tooltip-format-enumerate-connected = "{device_alias}";
            tooltip-format-enumerate-connected-battery = "{device_alias}\t 󰁹 {device_battery_percentage}%";
          };

          # Audio module that indicates volume and devices.
          pulseaudio = {
            format = "{icon}";
            # Activated when current pulseadio sink is actually muted.
            format-muted = "";
            # Activated when no headphone is connect and volume is at 0%
            format-off = "";
            states = {
              off = 0;
            };
            format-icons = {
              headphone = "";
              hands-free = "";
              headset = "";
              default = ["" ""];
            };
            tooltip-format = "{desc}\t{icon} {volume}%";
            scroll-step = 5;
            on-click = "pavucontrol";
            # Mute default sink on right click.
            on-click-right = "pactl set-sink-mute @DEFAULT_SINK@ toggle";
            # Ignore certain pulseaudio sinks. Use pactl list sinks and use the 'description'.
            ignored-sinks = [""];
          };

          # Network module that show basic information on current connections.
          network = {
            format = "󰲝";
            format-wifi = "󰖩";
            format-disconnected = "󱛅";
            format-disabled = "󰖪";
            format-ethernet = "󰲝";
            tooltip = true;
            tooltip-format = "{ifname} via {gwaddr} 󰊗";
            tooltip-format-wifi = "{essid} ({signalStrength}%) ";
            tooltip-format-ethernet = "{ifname} ";
            tooltip-format-disconnected = "Disconnected";
            on-click = "nmgui";
          };

          # Sway Notification Center module.
          "custom/notification" = {
            tooltip = false;
            format = "{icon}";
            format-icons =  {
              notification = "<span color='${red}'>󱅫</span>";
              none = "";
              dnd-notification = "<span color='${red}'>󰂛</span>";
              dnd-none = "󰂛";
              inhibited-notification = "<span color='${red}'>󱅫</span>";
              inhibited-none = "";
              dnd-inhibited-notification = "<span color='${red}'>󰂛</span>";
              dnd-inhibited-none = "󰂛";
            };
            return-type = "json";
            exec-if = "which swaync-client";
            exec = "swaync-client -swb";
            on-click = "swaync-client -t -sw";
            on-click-right = "swaync-client -d -sw";
            escape = true;
          };

          # Blank audio indicator.
          # This module indicates whether blank audio is playing in the background or not.
          "custom/blank-audio" = {
            # Check to see if the blank audio script is currently running, and then
            # return the appropriate icon.
            exec = "[ -f /tmp/blank-audio/active ] && echo -n '󱑽' || echo -n ''";
            on-click = "toggle-blank-audio";
            interval = "once";
            # This signal will be used to update the module through:
            # pkill -RTMIN+1 waybar
            signal = 1;
            # Disables the module if the output is empty.
            tooltip = true;
            tooltip-format = "Blank audio is playing in the background.";
          };

          # Mako notification indicator.
          # mako has no notification center and no event stream, so the module only shows
          # the do-not-disturb state. It refreshes when `toggle-dnd` runs (signal 2).
          "custom/mako" = {
            # Both scripts come from mako.nix.
            exec = "mako-status";
            return-type = "json";
            format = "{icon}";
            format-icons = {
              default = "";
              dnd = "󰂛";
            };
            interval = "once";
            # Used by `toggle-dnd`: pkill -RTMIN+2 waybar
            signal = 2;
            tooltip = true;
            # Left click: show the last dismissed notification again.
            on-click = "makoctl restore";
            # Right click: toggle do-not-disturb.
            on-click-right = "toggle-dnd";
            # Middle click: dismiss all notifications.
            on-click-middle = "makoctl dismiss --all";
          };

          # Battery indicator.
          battery = {
            interval = 30;
            # Used as CSS classes: #battery.warning / #battery.critical
            states = {
              warning = 30;
              critical = 15;
            };
            format = "{icon}";
            format-charging = "󰂄";
            format-plugged = "󰚥";
            # Set to your charge limit (see services.tlp in the NixOS part), if any.
            full-at = 80;
            format-icons = [ "󰁺" "󰁻" "󰁼" "󰁽" "󰁾" "󰁿" "󰂀" "󰂁" "󰂂" "󰁹" ];
          };
        };

        # A function that merges an attribute with the module definitions
        # to the following waybar declaration.
        createBar = bar: lib.trivial.mergeAttrs waybarModules bar;
      in 
    {
      # This is the primary monitor's bar Niri.
      niri = createBar {
        # ------ General Settings -----

        # Whether the bar should be displayed on top or behind of windows.
        layer = "top";
        # No 'output' set: the bar is shown on every connected monitor.
        position = "left";
        width = 40;
        # CSS margin value around the bar. It can be used for a floating bar.
        margin = "0";
        # Size of gaps in between the modules.
        spacing = 12;
        # The added as a CSS class, used to style multiple bars.
        name = "niri";
        # This will try to always center the "modules-center" block when possible.
        fixed-center = true;
        # Reload the CSS styles if any change on the stylesheet is noticed.
        reload_style_on_change = true;

        # Modules to be placed on each part of the bar.
        modules-left = [
          "niri/workspaces"
        ];
        modules-center = [
        ];
        modules-right = [
          "tray"
          "custom/blank-audio"
          "pulseaudio"
          "bluetooth"
          "custom/mako"
          "network"
        ]
        # Only add the battery module if the home manager laptop profile has been loaded.
        ++ lib.optional isLaptop "battery"
        ++ [ "clock" ];
      };
    };
  };
}